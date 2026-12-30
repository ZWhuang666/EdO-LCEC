# General
    JsonBatch is a method to set parameters in a json file, for the EDO-LCEC to do batch calibration automatically.
    EDO-LCEC now can support 3 different kinds of JsonBatch, named by type1, type2, type3. (if batchType not assigned, default is Type2)

## Type 1

Type 1 Json Batch is mainly used for clouds and image with different intrinsic and extrinsic, like dataset TF70.
put the clouds and image in the test File Folder, and put the true json files in the trueJsonFolder.

| Subject         | description |  
|:----------------|:-----------:|
| targetFolder    | the output folder of the calibration  |
| batchType       | 1                                     |
| testFileFolder  | the folder of the pcd and image files |
| trueJsonFolder  | the folder of the true json files     |

an example is provided at [Type1JsonBatchExample.json](./Type1JsonBatchExample.json).
## Type 2
when we have several group of clouds and images, each group with the same true json, Type 2 is designed for this situation.

| Subject         | description |  
|:----------------|:-----------:|
| targetFolder    | the output folder of the calibration  |
| batchType       | 2                                     |
| foldersQty      |                                       |
| motherFolder    | the mother folder of all files |
| selFolder       | the sub folders under the mother folder,which contains pcd and pngs |
| pRCJson | the prefix name of pRCJson
| trueJson | the prefix name of trueJson  |     |

an example is provided at [Type2JsonBatchExample.json](./Type2JsonBatchExample.json).

## Type 3

Type 3 is the expand of Type2. give you more choice to set the data selection.

| Subject           | description                                    | example | 
|:------------------|:----------------------------------------------:|:-:|
| targetFolder      | the output folder of the calibration           | "targetFolder": "EDOTest",|
| batchType         | 3                                              |
| FoldersQty        | the Qty of Folders to be auto calibrated.      |
| picNum            | an array of pic nums in each Folder            |
| startF            | an array of start File Location in each Folder |
| picGap            | an array of pic gap in each Folder             |
| dsNum             | an array of data nums in each Folder           |
| motherFolder      | the mother Folder of all below sub Folders     |
| trueJsonSubFolder | path of sub folder with true json files        |
| pRCJsonSubFolder  | path os sub folder with pRC json files         |
| selFolder         | path of folders with pcd and images            |
| pRCJson           | pRC json file name                             |
| trueJson          | true json file name                            |

an example is provided at [Type3JsonBatchExample.json](./Type3JsonBatchExample.json).

