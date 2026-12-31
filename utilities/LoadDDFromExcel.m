function LoadDDFromExcel
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % File Name: LoadDDFromExcel

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % You must give the fisrt row and end row.
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    [filename, pathname] = uigetfile({'*.xlsx'},'Pick a file');   
    if isequal(filename, 0)
        return;   % 用户取消，直接退出
    end
    fprintf(' Reading parameters from %s ...\n', filename); 
    %% Observed Signal generate 
         [~,txt,raw] = xlsread([pathname filename],'DDSignal');
         len_row = length((txt(:,1)));
         if(len_row <= 1)
            disp('DD Signal data is empty!');
         else
            %首先建立一个m文件
            MFileName = 'DD_ObservedSignal.m'; 
            % w 清空重写
            fid3 = fopen([pathname '\Signal\' MFileName],'w');
            % Write Header
            fprintf(fid3, '%s \n', '%% =================== Signal data FILE INFORMATION ================== %');
            fprintf(fid3, '%s \n', '%');
            fprintf(fid3, '%s \n', ['% CREATION DATE              : ' date]);
            Author='yyx';
            fprintf(fid3, '%s \n', ['% AUTHOR                     : ' Author]);
            fprintf(fid3, '%s \n', '%');
            fprintf(fid3, '%s \n', '% DESCRIPTION                :');
            fprintf(fid3, '%s \n', ['% Excel Sourcefile           : ' pathname filename]);
            fprintf(fid3, '%s \n', '%');
            fprintf(fid3, '%s \n', '% ================================================================== %');  
            fprintf(fid3, '\n\n');
            for i = 2 : len_row 
                if(strcmp('',txt(i,1)))
                    %if Signal name is empty, continue
                    continue;
                elseif(~strcmp('',txt(i,1))&&(strcmp('',txt(i,2)))&&...
                        (strcmp('',txt(i,4)))&&(strcmp('',txt(i,5)))&&...
                        (strcmp('',txt(i,6)))&&(strcmp('',txt(i,7)))&&(strcmp('',txt(i,8)))&&...
                        (strcmp('',txt(i,10)))&&(strcmp('',txt(i,11))))
                    %if Signal name is not empty and other is empty, continue
                    continue;
                else
                    try
                        fprintf(fid3, '%s \n', '%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%');
                        str_name = char(txt(i,1));  
                        fprintf(fid3,[str_name, ' = mpt.Signal;\n']);
                        dimension = char(txt(i,2));                            
                        fprintf(fid3,[str_name,'.Dimensions ','= ',dimension,';\n']);
                        if(~strcmp('',txt(i,3)))
                            Description = split(txt(i,3),newline);                                
                            fprintf(fid3,[str_name,'.Description = ','''']);
                            for p = 1:length(Description)
                                str_tmp = strcat(Description(p));
                                fprintf(fid3,char(str_tmp));
                            end                                
                            fprintf(fid3,['''',';\n']);
                        end 
                        if(~strcmp('',txt(i,11))&&(strcmp('double',txt(i,11))||strcmp('single',txt(i,11))||...
                                strcmp('int8',txt(i,11))||strcmp('uint8',txt(i,11))||strcmp('int16',txt(i,11))||...
                                strcmp('uint16',txt(i,11))||strcmp('int32',txt(i,11))||strcmp('uint32',txt(i,11))||...
                                strcmp('boolean',txt(i,11))||contains(txt(i,11),'fixdt')||contains(txt(i,11),'Bus')||contains(txt(i,11),'Enum')))                                
                            fprintf(fid3,[str_name,'.DataType = ','''',char(txt(i,11)),'''',';\n']);
                        else                                
                            fprintf(fid3,[str_name,'.DataType = ','''','double','''',';\n']);
                            disp([str_name,' has no datatype definition or definition is mistake! Please check!']);
                        end                           
                        if(~strcmp('',txt(i,6)) )                                
                            fprintf(fid3,[str_name,'.Min = ',char(txt(i,6)),';\n']);
                        elseif(~isnan(cell2mat(raw(i,6))))
                            fprintf(fid3,[str_name,'.Min = ',num2str(raw{i,6}),';\n']);    
                        else                                
                            fprintf(fid3,[str_name,'.Min = [];\n']);
                        end 
                        if(~strcmp('',txt(i,7)))                                
                            fprintf(fid3,[str_name,'.Max = ',char(raw(i,7)),';\n']);
                        elseif(~isnan(cell2mat(raw(i,7))))
                            fprintf(fid3,[str_name,'.Max = ',num2str(raw{i,7}),';\n']);
                        else                                
                            fprintf(fid3,[str_name,'.Max = [];\n']);
                        end
                        if(~strcmp('',txt(i,8)))                                
                            fprintf(fid3,[str_name,'.InitialValue = ','''',char(txt(i,8)),'''',';\n']);
                        elseif(~isnan(cell2mat(raw(i,8))))
                            fprintf(fid3,[str_name,'.InitialValue = ','''',num2str(raw{i,8}),'''',';\n']);
                        else                                
                            fprintf(fid3,[str_name,'.InitialValue = ','''',' ','''',';\n']);
                        end                         
                        if(~strcmp('',txt(i,9))&&~strcmp('/',txt(i,9)))
                            if(strcmp('%',txt(i,7)))
                                fprintf(fid3,[str_name,'.Unit = ','''','%%','''',';\n']); 
                            else
                                fprintf(fid3,[str_name,'.Unit = ','''',char(txt(i,9)),'''',';\n']); 
                            end                                
                        else                                 
                            fprintf(fid3,[str_name,'.Unit = ','''',' ','''',';\n']); 
                        end 
                        if(strcmp('SimulinkGlobal',txt(i,10))||strcmp('ExportedGlobal',txt(i,10))||...
                                strcmp('ImportedExtern',txt(i,10))||strcmp('ImportedExternPointer',txt(i,10)))
                            CSCType = char(txt(i,10));                                                             
                            fprintf(fid3,[str_name,'.CoderInfo.StorageClass = ','''',CSCType,'''',';\n']);
                        elseif(strcmp('Global',txt(i,10))||strcmp('Volatile',txt(i,10))||strcmp('ExportToFile',txt(i,10))||...
                                strcmp('Reusable',txt(i,10)))
                            CSCType = char(txt(i,10));                                
                            fprintf(fid3,[str_name,'.CoderInfo.StorageClass = ','''','Custom','''',';\n']);                                
                            fprintf(fid3,[str_name,'.CoderInfo.CustomStorageClass = ','''',CSCType,'''',';\n']);                                                                
                            fprintf(fid3,[str_name,'.CoderInfo.CustomAttributes.DefinitionFile= ','''',char(txt(i,12)),'''',';\n']);                                                               
                            fprintf(fid3,[str_name,'.CoderInfo.CustomAttributes.HeaderFile = ','''',char(txt(i,13)),'''',';\n']); 
                        elseif(strcmp('ImportFromFile',txt(i,10))||strcmp('GetSet',txt(i,10)))
                            CSCType = char(txt(i,10));                               
                            fprintf(fid3,[str_name,'.CoderInfo.StorageClass = ','''','Custom','''',';\n']);                                
                            fprintf(fid3,[str_name,'.CoderInfo.CustomStorageClass = ','''',CSCType,'''',';\n']);                                                             
                            fprintf(fid3,[str_name,'.CoderInfo.CustomAttributes.HeaderFile = ','''',char(txt(i,13)),'''',';\n']);
                        elseif(strcmp('FileScope',txt(i,10))||strcmp('Struct',txt(i,10))||strcmp('StructVolatile',txt(i,10)))
                            CSCType = char(txt(i,10));                                
                            fprintf(fid3,[str_name,'.CoderInfo.StorageClass = ','''','Custom','''',';\n']);                                
                            fprintf(fid3,[str_name,'.CoderInfo.CustomStorageClass = ','''',CSCType,'''',';\n']);
                        else                                                              
                            fprintf(fid3,[str_name,'.CoderInfo.StorageClass = ','''','Auto','''',';\n']); 
                        end
                    catch
                        disp([str_name,' signal process error!!!']);
                        error('stats');                        
                    end
                end
            end
            disp('Observed signal success！');
         end
         fclose(fid3);
         clear txt;
         clear raw;

        %% generate parameter 
        [~,txt,raw] = xlsread([pathname filename],'CalibParameter');
        len_row = length((txt(:,1)));
        if(len_row <= 1)
            disp('Parameter data is empty!');
        else
            %首先建立一个m文件
            MFileName = 'Parameter_Global.m' ;            
            fid4 = fopen([pathname '\Parameter\' MFileName],'w');
            % Write Header
            fprintf(fid4, '%s \n', '%% =================== Parameter data FILE INFORMATION ================== %');
            fprintf(fid4, '%s \n', '%');
            fprintf(fid4, '%s \n', ['% CREATION DATE              : ' date]);
            Author='yyx';
            fprintf(fid4, '%s \n', ['% AUTHOR                     : ' Author]);
            fprintf(fid4, '%s \n', '%');
            fprintf(fid4, '%s \n', '% DESCRIPTION                :');
            fprintf(fid4, '%s \n', ['% Excel Sourcefile           : ' pathname filename]);
            fprintf(fid4, '%s \n', '%');
            fprintf(fid4, '%s \n', '% ================================================================== %');  
            fprintf(fid4, '\n\n');
            for i = 2 : len_row 
                if(strcmp('',txt(i,1))) 
                    continue;
                elseif(~strcmp('',txt(i,1))&&(strcmp('',txt(i,2)))&&...
                    (strcmp('',txt(i,3)))&&(strcmp('',txt(i,4)))&&(strcmp('',txt(i,5)))&&...
                    (strcmp('',txt(i,6)))&&(strcmp('',txt(i,7)))&&(strcmp('',txt(i,8)))&&...
                    (strcmp('',txt(i,9)))&&(strcmp('',txt(i,10)))&&(strcmp('',txt(i,11))))
                    continue;
                else
                    try
                        fprintf(fid4, '%s \n', '%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%');
                        str_name = char(txt(i,1));
                        str_tmp = strcat(str_name, ' =', ' Simulink.Parameter',';');                        
                        fprintf(fid4,'  %s\n',char(str_tmp));
                        if(~strcmp('',txt(i,6)) || ~isnan(cell2mat(raw(i,6))))
                            ValueTemp = char(txt(i,6));
                            str_tmp = strcat(str_name,'.','Value ',32,'=',32,ValueTemp,';');
                            fprintf(fid4,'  %s\n',char(str_tmp));
                            if(~contains(ValueTemp,'[')&&~contains(ValueTemp,']'))
                                if(strcmp('',txt(i,2)))
                                    disp([str_name,' value dimension have no difinetion, please check!!!']);
                                elseif(strcmp('1',txt(i,2)))
                                    dimension = '1';
                                    str_tmp = strcat(str_name,'.','Dimensions ',32,'= ',32,'[1',32,dimension,']',';');
                                    fprintf(fid4,'  %s\n',char(str_tmp));
                                else
                                    disp([str_name,' value dimension is not right,please check!!!']);
                                end                                  
                            else                                    
                                if(strcmp('',txt(i,2)))
                                    disp([str_name,' value dimension have no difinetion,please check!!!']);
                                else
                                    dimension = char(txt(i,2));
                                    str_tmp = strcat(str_name,'.','Dimensions ',32,'= ',32,'[1',32,dimension,']',';');
                                    fprintf(fid4,'  %s\n',char(str_tmp));
                                end                                      
                             end         
                        else
                            disp([str_name,' have no value!!!']);
                        end
                        if(~strcmp('',txt(i,4)))
                            minTemp = char(txt(i,4));
                            str_tmp = strcat(str_name,'.','Min ',32,'=',32,minTemp,';');
                            fprintf(fid4,'  %s\n',char(str_tmp));
                        end
                        if(~strcmp('',txt(i,5)))
                            maxTemp = char(txt(i,5));
                            str_tmp = strcat(str_name,'.','Max ',32,'=',32,maxTemp,';');
                            fprintf(fid4,'  %s\n',char(str_tmp));
                        end
                        if(~strcmp('',txt(i,3)))
                            Description = split(txt(i,3),newline);                                
                            str_tmp = strcat(str_name,'.','Description',' = ','''');
                            fprintf(fid4,'  %s',char(str_tmp));
                            for p = 1:length(Description)
                                str_tmp = strcat(Description(p));
                                fprintf(fid4,char(str_tmp));
                            end
                            str_tmp = strcat('''',';');
                            fprintf(fid4,'%s\n',char(str_tmp));
                        end
                        if(~strcmp('',txt(i,7)))
                            str_tmp = strcat(str_name,'.','Unit',' = ',32,'''',char(txt(i,7)),'''',';'); 
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                        else
                            str_tmp = strcat(str_name,'.','Unit',' = ',32,'''',' ','''',';'); 
                            fprintf(fid4,'  %s\n',char(str_tmp));
                        end 
                        if(strcmp('SimulinkGlobal',txt(i,8))||strcmp('ExportedGlobal',txt(i,8))||...
                                strcmp('ImportedExtern',txt(i,8))||strcmp('ImportedExternPointer',txt(i,8)))
                            CSCType = char(txt(i,8));
                            str_tmp = strcat(str_name,'.','CoderInfo','.','StorageClass',32,' = ',32,'''',CSCType,'''',';');                                
                            fprintf(fid4,'  %s\n',char(str_tmp));
                        elseif(strcmp('Global',txt(i,8))||strcmp('Volatile',txt(i,8))||strcmp('ConstVolatile',txt(i,8))||...
                                strcmp('Const',txt(i,8))||strcmp('ExportToFile',txt(i,8)))
                            CSCType = char(txt(i,8));
                            str_tmp = strcat(str_name,'.','CoderInfo','.','StorageClass',' = ','''','Custom','''',';');
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                            str_tmp = strcat(str_name,'.','CoderInfo','.','CustomStorageClass',' = ','''',CSCType,'''',';');
                            fprintf(fid4,'  %s\n',char(str_tmp));
                            str_tmp = strcat(str_name,'.','CoderInfo','.','CustomAttributes','.','DefinitionFile',' = ','''',txt(i,10),'''',';');                                
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                            str_tmp = strcat(str_name,'.','CoderInfo','.','CustomAttributes','.','HeaderFile',' = ','''',txt(i,11),'''',';');                                
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                        elseif(strcmp('Define',txt(i,8))||strcmp('ImportedDefine',txt(i,8))||strcmp('ImportFromFile',txt(i,8)))
                            CSCType = char(txt(i,8));
                            str_tmp = strcat(str_name,'.','CoderInfo','.','StorageClass',' = ','''','Custom','''',';');
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                            str_tmp = strcat(str_name,'.','CoderInfo','.','CustomStorageClass',' = ','''',CSCType,'''',';');
                            fprintf(fid4,'  %s\n',char(str_tmp));
                            str_tmp = strcat(str_name,'.','CoderInfo','.','CustomAttributes','.','HeaderFile',' = ','''',txt(i,11),'''',';');                                
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                        elseif(strcmp('FileScope',txt(i,8))||strcmp('Struct',txt(i,8))||strcmp('StructVolatile',txt(i,8))||strcmp('StructConst',txt(i,8)))
                            CSCType = char(txt(i,8));
                            str_tmp = strcat(str_name,'.','CoderInfo','.','StorageClass',' = ','''','Custom','''',';');
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                            str_tmp = strcat(str_name,'.','CoderInfo','.','CustomStorageClass',' = ','''',CSCType,'''',';');
                            fprintf(fid4,'  %s\n',char(str_tmp));
                        else
                            str_tmp = strcat(str_name,'.','CoderInfo','.','StorageClass',' = ','''','Auto','''',';');                                
                            fprintf(fid4,'  %s\n',char(str_tmp)); 
                        end
                        if(isempty(strmatch('',txt(i,9),'exact'))&&(strcmp('double',txt(i,9))||strcmp('single',txt(i,9))||...
                                strcmp('int8',txt(i,9))||strcmp('uint8',txt(i,9))||strcmp('int16',txt(i,9))||...
                                strcmp('uint16',txt(i,9))||strcmp('int32',txt(i,9))||strcmp('uint32',txt(i,9))||...
                                strcmp('boolean',txt(i,9))||contains(txt(i,9),'fixdt')||contains(txt(i,9),'Bus')))
                            str_tmp = strcat(str_name,'.','DataType',' = ','''',txt(i,9),'''',';'); 
                            fprintf(fid4,'  %s\n',char(str_tmp));
                        else
                            str_tmp = strcat(str_name,'.','DataType',' = ','''',txt(i,9),'''',';'); 
                            fprintf(fid4,'  %s\n',char(str_tmp));
                            disp([str_name,' has no datatype definition or definition is mistake! Please check!']);
                        end        
                    catch
                        disp([str_name,' signal process error!!!']);
                        error('stats');                         
                    end
                end
            end                 
        end
        fclose(fid4);
        clear txt;
        clear raw;
        pause(2);
         %% generate domain parameter 
        [num,txt,raw] = xlsread([pathname filename],'DDSignal');
        len_row = length((txt(:,1)));
        MFileName = 'DomainParameterDefinition.m' ;            
        fid5 = fopen([pathname '\Parameter\' MFileName],'w');
        % Write Header
        fprintf(fid5, '%s \n', '%% =================== Parameter data FILE INFORMATION ================== %');
        fprintf(fid5, '%s \n', '%');
        fprintf(fid5, '%s \n', ['% CREATION DATE              : ' date]);
        Author='yyx';
        fprintf(fid5, '%s \n', ['% AUTHOR                     : ' Author]);
        fprintf(fid5, '%s \n', '%');
        fprintf(fid5, '%s \n', '% DESCRIPTION                :');
        fprintf(fid5, '%s \n', ['% Excel Sourcefile           : ' filename]);
        fprintf(fid5, '%s \n', '%');
        fprintf(fid5, '%s \n', '% ================================================================== %');  
        fprintf(fid5, '\n\n');
        for i = 2 : len_row
            idx = [];
            lenIdx = 0;
            str_tmp = txt{i,4};
            num_tmp = txt{i,5};
            num = 1;
            if(~strcmp('',txt(i,4)) && ~strcmp('',txt(i,5)))
                fprintf(fid5, '%s \n', '%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%');
                idx = strfind(raw{i,4},newline);
                lenIdx = length(idx);
                for j = 1 : lenIdx
                    if(j == 1)
                        str_tmp1 = strcat(str_tmp(1:idx(1)-1),32,'=',32,num_tmp(1),';');
                        fprintf(fid5,'%s\n',char(str_tmp1));
                    elseif(j == 2)
                        str_tmp2 = strcat(str_tmp(idx(1)+1:idx(2)),32,'=',32,num_tmp(3),';');
                        fprintf(fid5,'%s\n',char(str_tmp2));
                    elseif(j == 3)
                        str_tmp3 = strcat(str_tmp(idx(2)+1:idx(3)),32,'=',32,num_tmp(5),';');
                        fprintf(fid5,'%s\n',char(str_tmp3));
                    elseif(j == 4)
                        str_tmp4 = strcat(str_tmp(idx(3)+1:idx(4)),32,'=',32,num_tmp(7),';');
                        fprintf(fid5,'%s\n',char(str_tmp4));
                    elseif(j == 5)
                        str_tmp5 = strcat(str_tmp(idx(4)+1:idx(5)),32,'=',32,num_tmp(9),';');
                        fprintf(fid5,'%s\n',char(str_tmp5));
                    elseif(j == 6)
                        str_tmp6 = strcat(str_tmp(idx(5)+1:idx(6)),32,'=',32,num_tmp(11),';');
                        fprintf(fid5,'%s\n',char(str_tmp6));
                    elseif(j == 7)
                        str_tmp7 = strcat(str_tmp(idx(6)+1:idx(7)),32,'=',32,num_tmp(13),';');
                        fprintf(fid5,'%s\n',char(str_tmp7));
                    end
                end
                str_tmp8 = strcat(str_tmp(idx(lenIdx) + 1:end),32,'=',32,num_tmp( 2 * lenIdx + 1),';');
                fprintf(fid5,'%s\n',char(str_tmp8));
            else
                continue;
            end
        end
        fclose(fid5);
        clear txt;
        clear raw;
        %% generate common domain parameter 
        [num,txt,raw] = xlsread([pathname filename],'CD');
        len_row = length((txt(:,1)));
        MFileName = 'CommonDomainParameterDefinition.m' ;            
        fid6 = fopen([pathname '\Parameter\' MFileName],'w');
        % Write Header
        fprintf(fid6, '%s \n', '%% =================== Parameter data FILE INFORMATION ================== %');
        fprintf(fid6, '%s \n', '%');
        fprintf(fid6, '%s \n', ['% CREATION DATE              : ' date]);
        Author='yyx';
        fprintf(fid6, '%s \n', ['% AUTHOR                     : ' Author]);
        fprintf(fid6, '%s \n', '%');
        fprintf(fid6, '%s \n', '% DESCRIPTION                :');
        fprintf(fid6, '%s \n', ['% Excel Sourcefile           : ' filename]);
        fprintf(fid6, '%s \n', '%');
        fprintf(fid6, '%s \n', '% ================================================================== %');  
        fprintf(fid6, '\n\n');
        for i = 2 : len_row
            idx = [];
            lenIdx = 0;
            str_tmp = txt{i,1};
            num_tmp = txt{i,2};
            num = 1;
            if(~strcmp('',txt(i,1)) && ~strcmp('',txt(i,2)))
                fprintf(fid6, '%s \n', '%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%');
                str_tmp8 = strcat(str_tmp,32,'=',32,num_tmp,';');
                fprintf(fid6,'%s\n',char(str_tmp8));
            else
                continue;
            end
        end
        fclose(fid6);
end