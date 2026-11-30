<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Delft_TPSC" description="Asset(s) being optimized: T-transport, P-production, S-storage, C-consumption (manual input)" id="079d1c55-6b95-4198-be10-88c53b39cc95" version="28" esdlVersion="v2401">
  <instance xsi:type="esdl:Instance" id="b5d2f9ba-899f-4ed3-a1a6-468083080c29" name="Untitled Instance">
    <area xsi:type="esdl:Area" id="ab5cb07c-1842-4bb1-872f-480a19feabb5" name="Untitled Area">
      <asset xsi:type="esdl:HeatingDemand" id="a11c72f9-a5e8-4e33-9504-7a44a29b9861" name="Buitenhof" power="15000000.0">
        <geometry xsi:type="esdl:Point" lat="51.99288778894706" lon="4.336295127868653"/>
        <costInformation xsi:type="esdl:CostInformation" id="c2ff7736-4d07-40c4-b88b-d44020e82a0c">
          <installationCosts xsi:type="esdl:SingleValue" id="3809a2c0-6948-46db-88eb-fd134aab7eaa" value="14800000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="c4d6be57-0a46-44e8-bc77-19d5f8e50393"/>
          </installationCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="abcec1a4-5a73-460f-bec5-a8a4eaf6e210" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="7e5de7de-014a-42a2-846a-b7f5814043a4">
          <profile xsi:type="esdl:InfluxDBProfile" id="b874a903-cf1d-430d-84d1-0d37f7f732da" multiplier="8.4" startDate="2018-12-31T23:00:00.000000+0000" endDate="2019-12-31T22:00:00.000000+0000" host="https://profiles.warmingup.info" database="energy_profiles" filters="" measurement="Space Heat default profiles" field="SpaceHeat_and_HotWater_PowerProfile_2000_2010">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="2de34c49-31dd-4583-a4f4-3ea83b486fe0" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="85dbd2c0-1016-4e70-b5b6-1c7365664e17"/>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" id="8cf7ab21-57c6-4cbe-bb09-c85dad625d58" name="Voorhof" power="12500000.0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.9963708675561" lon="4.360003173351289"/>
        <costInformation xsi:type="esdl:CostInformation" id="3bdf9de3-591f-4308-bf82-ff3de6212a9e">
          <installationCosts xsi:type="esdl:SingleValue" id="eef48336-4c29-4354-bb80-6b7fd294a939" value="14900000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="92d5b36c-df97-4bdc-8892-9f12626616d4"/>
          </installationCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="f2a3d85d-8ffd-417f-8318-44733cde25ac" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="2ad472b1-9206-4cdb-8868-773a8c17e010">
          <profile xsi:type="esdl:InfluxDBProfile" id="c818b979-ec9d-4308-af6d-da31725fdb87" multiplier="6.6" startDate="2018-12-31T23:00:00.000000+0000" endDate="2019-12-31T22:00:00.000000+0000" host="https://profiles.warmingup.info" database="energy_profiles" filters="" measurement="Space Heat default profiles" field="SpaceHeat_and_HotWater_PowerProfile_1900_2000">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="2cdce875-65f6-4ce9-b7dd-c6438b24da2e" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="6b720396-8446-4d89-a619-50a22376a298"/>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" id="5c8d8519-4f57-475f-977d-103eb34a05f4" name="Tanthof Oost" power="10000000.0">
        <geometry xsi:type="esdl:Point" lat="51.988831287615405" lon="4.359710812568665"/>
        <costInformation xsi:type="esdl:CostInformation" id="c03f2c12-a72f-45f8-b807-9f9760d3df98">
          <installationCosts xsi:type="esdl:SingleValue" id="aa79e473-cee0-4150-8a01-91818beee51d" value="12200000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="959827d2-c4e7-40b5-b966-ee2eadec1020"/>
          </installationCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="e80fdb9d-52ee-4410-8097-0ae5df11f0ef" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="204913ef-b187-4738-8470-e59e7f6a9714">
          <profile xsi:type="esdl:InfluxDBProfile" id="de3378f7-4d12-4d9c-911b-db515083e2a4" multiplier="5.4" startDate="2018-12-31T23:00:00.000000+0000" endDate="2019-12-31T22:00:00.000000+0000" host="https://profiles.warmingup.info" database="energy_profiles" filters="" measurement="Space Heat default profiles" field="SpaceHeat_and_HotWater_PowerProfile_1900_2000">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="f0fbe6cf-7439-4a57-9137-c4452e3c7dda" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="41c40bc5-886c-438f-9371-bac4522d661c"/>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" id="9a85a5a3-d9e6-46a5-ad93-b82bae94a610" name="Tanthof West" power="15000000.0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.98550455015984" lon="4.34485673904419"/>
        <costInformation xsi:type="esdl:CostInformation" id="00ace5bd-67c7-4a62-b0fa-febc65c35377">
          <installationCosts xsi:type="esdl:SingleValue" id="284ff297-b74f-43f7-ae0c-e6c601cfd0a0" value="16200000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="a39eb8e2-bd22-4761-9f1b-52852b842198"/>
          </installationCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="9de82a78-c855-4870-83e8-eb0b1e14ebfb" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="f9a34d85-09b6-4027-bfa0-460e81c71af6">
          <profile xsi:type="esdl:InfluxDBProfile" id="ba1039b5-a536-4eeb-8b67-7c298ce85e47" multiplier="7.2" startDate="2018-12-31T23:00:00.000000+0000" endDate="2019-12-31T22:00:00.000000+0000" host="https://profiles.warmingup.info" database="energy_profiles" filters="" measurement="Space Heat default profiles" field="SpaceHeat_and_HotWater_PowerProfile_1900_2000">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="2554a536-e0fc-47ba-af67-94be7eaeb643" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="32d1b44c-ef38-4ec8-b43d-781862255c42"/>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" id="79d559de-54f2-40b9-af9a-c62f499db523" name="TUDelft" power="10000000.0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99928395991665" lon="4.372908622026444"/>
        <costInformation xsi:type="esdl:CostInformation" id="b53671d4-85f8-4343-9189-cb73c03ce1fa">
          <installationCosts xsi:type="esdl:SingleValue" id="bc5540f5-f302-49ff-90d2-e0eb63c62d78" value="10600000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="8106a307-e78b-4075-a2e1-67c44d658d23"/>
          </installationCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="009d4384-b264-4b8c-9b1b-6526e17b065b" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="94f97ff2-e7d4-4282-a64d-2e096030a85f">
          <profile xsi:type="esdl:InfluxDBProfile" id="812bdd68-4c7f-4157-ace4-cabeba622024" multiplier="6.0" startDate="2018-12-31T23:00:00.000000+0000" endDate="2019-12-31T22:00:00.000000+0000" host="https://profiles.warmingup.info" database="energy_profiles" filters="" measurement="Space Heat default profiles" field="SpaceHeat_and_HotWater_PowerProfile_2000_2010">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="6a4e4835-ddee-4652-9cfa-2c8d49821d6f" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="0bdc51c5-a626-469a-85ad-bd6802ff5410"/>
      </asset>
      <asset xsi:type="esdl:GeothermalSource" id="9684c4fc-df93-4ead-8c10-b7b84eef895b" name="GeothermalSource_9684" state="OPTIONAL" power="30000000.0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.9993979035546" lon="4.369286298751832"/>
        <costInformation xsi:type="esdl:CostInformation" id="1a7f44ed-9928-4018-ae89-93fc26006857">
          <investmentCosts xsi:type="esdl:SingleValue" id="deeec39b-f982-47d7-94d8-506a1369832d" value="1360000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATT" description="Cost in EUR/MW" id="c27d23a2-65ea-46d8-af4e-23dbb5aa31a1"/>
          </investmentCosts>
          <variableOperationalCosts xsi:type="esdl:SingleValue" id="cc9a45bd-ad00-46b6-98de-2f49b2bd4ca9" value="2.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATTHOUR" description="Cost in EUR/MWh" id="06dcc290-0b6e-4a29-893a-8fea9b6c621c"/>
          </variableOperationalCosts>
          <fixedMaintenanceCosts xsi:type="esdl:SingleValue" id="79301677-cc69-4f1b-a257-ff4532af506e" value="91000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATT" description="Cost in EUR/MW" id="d8c9c99e-0ad4-42ce-b3b4-1b059b849e1b"/>
          </fixedMaintenanceCosts>
        </costInformation>
        <port xsi:type="esdl:OutPort" id="fa77af71-df5c-4ad8-9a1b-c6a68c6d87de" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="2b78d35e-c5f0-4248-9e5b-d2e88bc02985"/>
        <port xsi:type="esdl:InPort" id="8b9b3b28-f224-4642-8b37-f84fcf540c2e" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="1f546307-5d1a-49cc-9af4-f54367be157c"/>
      </asset>
      <asset xsi:type="esdl:ResidualHeatSource" id="49c218d4-f760-4ec5-87ac-025edb5b7ade" name="WarmteLinQ" state="OPTIONAL" power="30000000.0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.994716067408795" lon="4.350041449069978"/>
        <costInformation xsi:type="esdl:CostInformation" id="4e42c17c-099f-4502-97a5-f61a1eb85fff">
          <investmentCosts xsi:type="esdl:SingleValue" id="e7c2afa1-9c98-4782-a333-70e6e88450ff" value="1500.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="KILO" perUnit="WATT" description="Cost in EUR/kW" id="567edf19-ed77-4ea3-ba9f-aa0fa02714d4"/>
          </investmentCosts>
          <installationCosts xsi:type="esdl:SingleValue" id="27925fa4-a569-47ab-bd3c-96582aced86e" value="100000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="f3841943-2eac-4042-a9e1-0cab7c53634b"/>
          </installationCosts>
          <variableOperationalCosts xsi:type="esdl:SingleValue" id="2b0e678f-609e-4c81-840b-570238b136be" value="8.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATTHOUR" description="Cost in EUR/MWh" id="49989bd5-6da8-4c63-8335-05999f98cb40"/>
          </variableOperationalCosts>
          <fixedMaintenanceCosts xsi:type="esdl:SingleValue" id="6421b892-5d24-4e58-a835-ffdc7ee177e8" value="29000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATT" description="Cost in EUR/MW" id="b2efb396-b4a9-448f-a0cb-af4cc7f65496"/>
          </fixedMaintenanceCosts>
          <fixedOperationalCosts xsi:type="esdl:SingleValue" id="a2ccb243-24ff-4e8f-b9eb-231061a5dc6c" value="35.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="KILO" perUnit="WATT" description="Cost in EUR/kW" id="cccd7a17-cf1b-42ab-968d-4a08245b7691"/>
          </fixedOperationalCosts>
        </costInformation>
        <port xsi:type="esdl:OutPort" id="577714a4-c560-4b64-a70e-09bf12a65b1c" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="479a2393-d053-4a67-bc54-ea7ee755df37"/>
        <port xsi:type="esdl:InPort" id="3bef437b-1f74-4920-be2c-14d60e9d5e79" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="761850a1-7282-420b-a3cc-59b33be2158f"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="0602f235-45dc-47f7-9e7b-7ca06a04cbef" name="Joint_0602">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99483002267327" lon="4.350956082344056"/>
        <port xsi:type="esdl:InPort" id="52ab4605-e440-4362-8b6a-1da389276935" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="f67a61ad-623d-4280-b28a-936e51978630"/>
        <port xsi:type="esdl:OutPort" id="149aacff-a165-4d36-af77-fbb1c5c93ae4" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="1dcbfe8e-c388-46f4-b247-ad34ecbf7c42 bbf4b6d0-6840-48b2-825c-dd606c2be162"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe1" name="Pipe1" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="63.9" diameter="DN500" related="Pipe1_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lat="51.994716067408795" lon="4.350041449069978"/>
          <point xsi:type="esdl:Point" lat="51.99483002267327" lon="4.350956082344056"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="e133f20c-69af-493a-8284-37f8c6a3de0d">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="479a2393-d053-4a67-bc54-ea7ee755df37" name="In" connectedTo="577714a4-c560-4b64-a70e-09bf12a65b1c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="f67a61ad-623d-4280-b28a-936e51978630" name="Out" connectedTo="52ab4605-e440-4362-8b6a-1da389276935" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe2" name="Pipe2" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1358.7" diameter="DN500" related="Pipe2_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lat="51.99483002267327" lon="4.350956082344056"/>
          <point xsi:type="esdl:Point" lat="51.99644188056501" lon="4.350264072418214"/>
          <point xsi:type="esdl:Point" lat="51.9957020185738" lon="4.345843791961671"/>
          <point xsi:type="esdl:Point" lat="51.99586716739971" lon="4.3448781967163095"/>
          <point xsi:type="esdl:Point" lat="51.994327956723374" lon="4.344298839569093"/>
          <point xsi:type="esdl:Point" lat="51.99383249138507" lon="4.340769052505494"/>
          <point xsi:type="esdl:Point" lat="51.993218106751065" lon="4.337282180786134"/>
          <point xsi:type="esdl:Point" lat="51.99313883070034" lon="4.3360376358032235"/>
          <point xsi:type="esdl:Point" lat="51.99287787937531" lon="4.336284399032594"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="0d01156b-596d-4998-a6c6-e58416fc9213">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="1dcbfe8e-c388-46f4-b247-ad34ecbf7c42" name="In" connectedTo="149aacff-a165-4d36-af77-fbb1c5c93ae4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="7e5de7de-014a-42a2-846a-b7f5814043a4" name="Out" connectedTo="abcec1a4-5a73-460f-bec5-a8a4eaf6e210" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe3" name="Pipe3" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="393.93" diameter="DN500" related="Pipe3_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99483002267327" lon="4.350956082344056"/>
          <point xsi:type="esdl:Point" lat="51.99418096924502" lon="4.351299405097962"/>
          <point xsi:type="esdl:Point" lat="51.99410169489909" lon="4.351382553577424"/>
          <point xsi:type="esdl:Point" lat="51.99395800978932" lon="4.351578354835511"/>
          <point xsi:type="esdl:Point" lat="51.994435306824016" lon="4.354295432567597"/>
          <point xsi:type="esdl:Point" lat="51.99453935359899" lon="4.3554139137268075"/>
          <point xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="526493c7-72b6-40fc-a63c-acb830ceb630">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="bbf4b6d0-6840-48b2-825c-dd606c2be162" name="In" connectedTo="149aacff-a165-4d36-af77-fbb1c5c93ae4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="0dd107f2-c1fd-4288-baeb-2f3c8271d781" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="6c855627-c430-48d7-a6c5-fd9743525713"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe4" name="Pipe4" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="484.9" diameter="DN500" related="Pipe4_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
          <point xsi:type="esdl:Point" lat="51.99520656844105" lon="4.358192682266236"/>
          <point xsi:type="esdl:Point" lat="51.996230492672275" lon="4.357559680938722"/>
          <point xsi:type="esdl:Point" lat="51.99638242782106" lon="4.3584609031677255"/>
          <point xsi:type="esdl:Point" lat="51.99625031032962" lon="4.359673261642457"/>
          <point xsi:type="esdl:Point" lat="51.9963708675561" lon="4.360003173351289"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="526493c7-72b6-40fc-a63c-acb830ceb630">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="964df08b-9382-4fdf-8702-20f76758b8df" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="49117fc6-1ec2-4a7c-b432-78fabbe33029"/>
        <port xsi:type="esdl:OutPort" id="2ad472b1-9206-4cdb-8868-773a8c17e010" name="Out" connectedTo="f2a3d85d-8ffd-417f-8318-44733cde25ac" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="6a29891f-6712-4675-af74-72a2da1ae999" name="Joint_6a29">
        <geometry xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
        <port xsi:type="esdl:InPort" id="6c855627-c430-48d7-a6c5-fd9743525713" name="In" connectedTo="0dd107f2-c1fd-4288-baeb-2f3c8271d781 394b3c40-76dc-4674-b0ca-56d7be0b4f91" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="49117fc6-1ec2-4a7c-b432-78fabbe33029" name="Out" connectedTo="964df08b-9382-4fdf-8702-20f76758b8df 52d841d7-c0d3-45bf-adb9-e26d81b0f49d" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe5" name="Pipe5" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="223.2" diameter="DN500" related="Pipe5_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
          <point xsi:type="esdl:Point" lat="51.99272923553559" lon="4.356776475906373"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="439a7891-9620-4d6f-9634-9a68cbdf226c">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="52d841d7-c0d3-45bf-adb9-e26d81b0f49d" name="In" connectedTo="49117fc6-1ec2-4a7c-b432-78fabbe33029" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="b53856b1-ed70-4798-b319-6d19285faf0b" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="b70e4357-f83c-411c-9398-5788de26844b"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="dff991c2-f10a-4f0b-a96c-eac64ffc9fa5" name="Joint_dff9">
        <geometry xsi:type="esdl:Point" lat="51.99272923553559" lon="4.356776475906373"/>
        <port xsi:type="esdl:InPort" id="b70e4357-f83c-411c-9398-5788de26844b" name="In" connectedTo="b53856b1-ed70-4798-b319-6d19285faf0b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="722edfd1-7ad4-473c-aba3-134b5b59a729" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="a3e6d19a-77fb-4de9-82c4-8f699fb96e65 edd0ab42-3adc-4d41-9c7e-f40f9ae1c079"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe6" name="Pipe6" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1690.3" diameter="DN500" related="Pipe6_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lat="51.99272923553559" lon="4.356776475906373"/>
          <point xsi:type="esdl:Point" lat="51.992372488306984" lon="4.355274438858033"/>
          <point xsi:type="esdl:Point" lat="51.99189682091413" lon="4.352710247039796"/>
          <point xsi:type="esdl:Point" lat="51.992412127028295" lon="4.352324008941651"/>
          <point xsi:type="esdl:Point" lat="51.99191003396547" lon="4.349373579025269"/>
          <point xsi:type="esdl:Point" lat="51.99094547096928" lon="4.349910020828248"/>
          <point xsi:type="esdl:Point" lat="51.990251765558796" lon="4.346058368682862"/>
          <point xsi:type="esdl:Point" lat="51.99004695524001" lon="4.34612274169922"/>
          <point xsi:type="esdl:Point" lat="51.989921425871884" lon="4.345049858093263"/>
          <point xsi:type="esdl:Point" lat="51.99002052803386" lon="4.3442773818969735"/>
          <point xsi:type="esdl:Point" lat="51.98775433709859" lon="4.344288110733033"/>
          <point xsi:type="esdl:Point" lat="51.987106832910484" lon="4.344545602798463"/>
          <point xsi:type="esdl:Point" lat="51.98591751511481" lon="4.344073534011842"/>
          <point xsi:type="esdl:Point" lat="51.985435171673814" lon="4.343891143798829"/>
          <point xsi:type="esdl:Point" lat="51.98550455015984" lon="4.34485673904419"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="f5f69d21-ea71-4559-b777-4bd90df73f82">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="edd0ab42-3adc-4d41-9c7e-f40f9ae1c079" name="In" connectedTo="722edfd1-7ad4-473c-aba3-134b5b59a729" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="f9a34d85-09b6-4027-bfa0-460e81c71af6" name="Out" connectedTo="9de82a78-c855-4870-83e8-eb0b1e14ebfb" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe7" name="Pipe7" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="403.93" diameter="DN500" related="Pipe7_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99272923553559" lon="4.356776475906373"/>
          <point xsi:type="esdl:Point" lat="51.992412127028295" lon="4.356948137283326"/>
          <point xsi:type="esdl:Point" lat="51.99057549608771" lon="4.358053207397462"/>
          <point xsi:type="esdl:Point" lat="51.989333415199866" lon="4.358868598937989"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="439a7891-9620-4d6f-9634-9a68cbdf226c">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="a3e6d19a-77fb-4de9-82c4-8f699fb96e65" name="In" connectedTo="722edfd1-7ad4-473c-aba3-134b5b59a729" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="3f4cfc75-908d-4cbd-a268-3e455ccbfc2a" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="c37bb2ed-d06d-454b-863e-a899b063f965"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe8" name="Pipe8" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="104.18" diameter="DN500" related="Pipe8_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.989333415199866" lon="4.358868598937989"/>
          <point xsi:type="esdl:Point" lat="51.988732182821614" lon="4.359276294708253"/>
          <point xsi:type="esdl:Point" lat="51.988831287615405" lon="4.359710812568665"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="439a7891-9620-4d6f-9634-9a68cbdf226c">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="c525a3e2-b021-484d-9e45-062e371b4d03" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="7c3ee187-3368-4672-bf37-f890454abf1b"/>
        <port xsi:type="esdl:OutPort" id="204913ef-b187-4738-8470-e59e7f6a9714" name="Out" connectedTo="e80fdb9d-52ee-4410-8097-0ae5df11f0ef" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="35aaffb9-9664-49ca-ac6e-230e4c5a2ef7" name="Joint_35aa">
        <geometry xsi:type="esdl:Point" lat="51.989333415199866" lon="4.358868598937989"/>
        <port xsi:type="esdl:InPort" id="c37bb2ed-d06d-454b-863e-a899b063f965" name="In" connectedTo="3f4cfc75-908d-4cbd-a268-3e455ccbfc2a fd13043b-7aa5-42ee-9804-fde0d8380177" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="7c3ee187-3368-4672-bf37-f890454abf1b" name="Out" connectedTo="c525a3e2-b021-484d-9e45-062e371b4d03" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe9" name="Pipe9" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="53.2" diameter="DN500" related="Pipe9_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.9993979035546" lon="4.369286298751832"/>
          <point xsi:type="esdl:Point" lat="51.99907826201701" lon="4.368723873049022"/>
          <point xsi:type="esdl:Point" lat="51.999074804467746" lon="4.368713647127152"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="2b31fbcd-64ee-421c-b50e-ef95d8369821">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="2b78d35e-c5f0-4248-9e5b-d2e88bc02985" name="In" connectedTo="fa77af71-df5c-4ad8-9a1b-c6a68c6d87de" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="5229a3e7-7b3d-483e-8860-b81d703356dc" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="2ff91621-5f74-4bf1-baf2-e843907ee452"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe10" name="Pipe10" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1823.8" diameter="DN500" related="Pipe10_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.999075217309446" lon="4.368705768138171"/>
          <point xsi:type="esdl:Point" lat="52.00129031634894" lon="4.36734437942505"/>
          <point xsi:type="esdl:Point" lat="52.00195082553958" lon="4.366765022277833"/>
          <point xsi:type="esdl:Point" lat="52.00175267380578" lon="4.36607837677002"/>
          <point xsi:type="esdl:Point" lat="52.00193761545127" lon="4.365262985229493"/>
          <point xsi:type="esdl:Point" lat="52.00136957796644" lon="4.363117218017579"/>
          <point xsi:type="esdl:Point" lat="52.000735481096655" lon="4.359748363494874"/>
          <point xsi:type="esdl:Point" lat="52.0004712714165" lon="4.359726905822755"/>
          <point xsi:type="esdl:Point" lat="52.000418429293354" lon="4.35884714126587"/>
          <point xsi:type="esdl:Point" lat="51.99948047122696" lon="4.354877471923829"/>
          <point xsi:type="esdl:Point" lat="51.99937478457907" lon="4.354426860809327"/>
          <point xsi:type="esdl:Point" lat="51.99734026797414" lon="4.354963302612306"/>
          <point xsi:type="esdl:Point" lat="51.99645509227514" lon="4.354534149169923"/>
          <point xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="c5831ec2-2c74-4575-87dd-0a354428f5dd">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="303f510d-a86d-4fb5-9746-5a7253780512" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="0def0a64-c010-4ef8-9834-b152e7e85884"/>
        <port xsi:type="esdl:OutPort" id="394b3c40-76dc-4674-b0ca-56d7be0b4f91" name="Out" connectedTo="6c855627-c430-48d7-a6c5-fd9743525713" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe11" name="Pipe11" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="102.7" diameter="DN500" related="Pipe11_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99907010839291" lon="4.368712976574899"/>
          <point xsi:type="esdl:Point" lat="51.998195700993726" lon="4.369195103645326"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="2b31fbcd-64ee-421c-b50e-ef95d8369821">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="1343b0ed-fafc-4677-9e5f-e38b13a73017" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="0def0a64-c010-4ef8-9834-b152e7e85884"/>
        <port xsi:type="esdl:OutPort" id="978d0d30-b56b-4b2b-85d1-187585acc6c0" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="8cc49167-e8ac-4063-ace2-7715b7e4c7e9"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe12" name="Pipe12" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1695.06" diameter="DN500" related="Pipe12_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.998195700993726" lon="4.369195103645326"/>
          <point xsi:type="esdl:Point" lat="51.99689107652307" lon="4.369930028915406"/>
          <point xsi:type="esdl:Point" lat="51.9963626102222" lon="4.370251893997193"/>
          <point xsi:type="esdl:Point" lat="51.99252443654816" lon="4.372708797454835"/>
          <point xsi:type="esdl:Point" lat="51.991962886131965" lon="4.369876384735108"/>
          <point xsi:type="esdl:Point" lat="51.991665591884065" lon="4.36783790588379"/>
          <point xsi:type="esdl:Point" lat="51.99131544279403" lon="4.3664753437042245"/>
          <point xsi:type="esdl:Point" lat="51.99050942882292" lon="4.364136457443238"/>
          <point xsi:type="esdl:Point" lat="51.9895514425295" lon="4.359169006347657"/>
          <point xsi:type="esdl:Point" lat="51.989333415199866" lon="4.358868598937989"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="2b31fbcd-64ee-421c-b50e-ef95d8369821">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="8d148f66-5ee2-4b70-9d2c-e6038be94ada" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="c264080b-5f9b-4bad-bd85-9f963dae742b"/>
        <port xsi:type="esdl:OutPort" id="fd13043b-7aa5-42ee-9804-fde0d8380177" name="Out" connectedTo="c37bb2ed-d06d-454b-863e-a899b063f965" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="b4633ecb-cda5-4343-9d51-af350a9c331b" name="Joint_b463">
        <geometry xsi:type="esdl:Point" lat="51.998195700993726" lon="4.369195103645326"/>
        <port xsi:type="esdl:InPort" id="8cc49167-e8ac-4063-ace2-7715b7e4c7e9" name="In" connectedTo="978d0d30-b56b-4b2b-85d1-187585acc6c0" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="c264080b-5f9b-4bad-bd85-9f963dae742b" name="Out" connectedTo="8d148f66-5ee2-4b70-9d2c-e6038be94ada dae970c0-5471-4ff2-8da5-802856320750" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="c2e017f0-3abb-40c5-8407-cfbe0ec2c947" name="Joint_c2e0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99907274025906" lon="4.368709498085082"/>
        <port xsi:type="esdl:InPort" id="2ff91621-5f74-4bf1-baf2-e843907ee452" name="In" connectedTo="5229a3e7-7b3d-483e-8860-b81d703356dc" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="0def0a64-c010-4ef8-9834-b152e7e85884" name="Out" connectedTo="303f510d-a86d-4fb5-9746-5a7253780512 1343b0ed-fafc-4677-9e5f-e38b13a73017" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:ATES" id="fe7869ed-0124-4fd9-acf4-2673e25e13d8" name="ATES_fe78" state="OPTIONAL" maxChargeRate="8000000.0" maxDischargeRate="8000000.0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99978431894982" lon="4.3704450130462655"/>
        <costInformation xsi:type="esdl:CostInformation" id="70cfe146-fb30-45a4-a093-bd5c4936aee1">
          <investmentCosts xsi:type="esdl:SingleValue" id="d89c613f-87e0-4e20-8639-37d912c8feb0" value="800000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATT" description="Cost in EUR/MW" id="2db8c10e-9145-4d95-b9b8-963a72e1c4c5"/>
          </investmentCosts>
          <installationCosts xsi:type="esdl:SingleValue" id="3c1e8f3e-45de-4e4f-b19b-a9cb6c840e54" value="2333594.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="352fe512-eb0c-463c-afa0-b342674be3c0"/>
          </installationCosts>
          <fixedMaintenanceCosts xsi:type="esdl:SingleValue" id="4f2b83c8-7380-4001-9f9d-c44f8424c1a5" value="9946.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATT" description="Cost in EUR/MW" id="e7f0ff2a-dcae-4984-9fe8-99e2a0454ed1"/>
          </fixedMaintenanceCosts>
          <fixedOperationalCosts xsi:type="esdl:SingleValue" id="a1dea600-02af-45ed-9e24-312619ebd7a5" value="2584.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perMultiplier="MEGA" perUnit="WATT" description="Cost in EUR/MW" id="334e152a-219e-482a-b139-4ccc02c8a1d7"/>
          </fixedOperationalCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="635c064c-ab4e-4b27-8ef1-25203f3e695a" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="fd52d394-5e5c-4ec7-997b-892cbaac7b2f"/>
        <port xsi:type="esdl:OutPort" id="9d9483df-56a8-4573-9b7b-dd010f2d4c6b" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="c239c723-07a9-40a6-9df6-9397ab1dcd93"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe13" name="Pipe13" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="137.58" diameter="DN500" related="Pipe13_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.998195700993726" lon="4.369195103645326"/>
          <point xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="5ab69aac-efed-4ade-8dd3-96720cd2a96f">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="dae970c0-5471-4ff2-8da5-802856320750" name="In" connectedTo="c264080b-5f9b-4bad-bd85-9f963dae742b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="9f7c58fc-73b3-44eb-8db2-678287121fc4" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="d1dc4544-73df-4689-b183-87a57224e015"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe14" name="Pipe14" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="148.28" diameter="DN500" related="Pipe14_ret">
        <dataSource xsi:type="esdl:DataSource" name="Logstor Product Catalogue Version 2020.03" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf"/>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
          <point xsi:type="esdl:Point" lat="51.99913038325009" lon="4.372783899307252"/>
          <point xsi:type="esdl:Point" lat="51.99928395991665" lon="4.372908622026444"/>
        </geometry>
        <costInformation xsi:type="esdl:CostInformation" id="5ab69aac-efed-4ade-8dd3-96720cd2a96f">
          <investmentCosts xsi:type="esdl:SingleValue" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344" value="4112.5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="METRE" description="Costs in EUR/m" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" name="steel" id="0cd8175f-14b0-4f30-a18f-937a32c41297" thermalConductivity="52.15"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.1381">
            <matter xsi:type="esdl:Material" name="PUR" id="21e5d784-94ab-44f0-a05e-74991b1afe1d" thermalConductivity="0.027"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0079">
            <matter xsi:type="esdl:Material" name="HDPE" id="a05c66fe-c101-4b70-afc6-411c72ef58f1" thermalConductivity="0.4"/>
          </component>
        </material>
        <port xsi:type="esdl:InPort" id="8fde4333-b89c-4c47-ac9c-e681a468ed87" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="8272611d-3d48-4c30-8558-3afd0ad72639"/>
        <port xsi:type="esdl:OutPort" id="94f97ff2-e7d4-4282-a64d-2e096030a85f" name="Out" connectedTo="009d4384-b264-4b8c-9b1b-6526e17b065b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="e393baab-5f43-4f69-bf6e-d10bbbb0a0ef" name="Joint_e393">
        <geometry xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
        <port xsi:type="esdl:InPort" id="d1dc4544-73df-4689-b183-87a57224e015" name="In" connectedTo="9f7c58fc-73b3-44eb-8db2-678287121fc4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="8272611d-3d48-4c30-8558-3afd0ad72639" name="Out" connectedTo="8fde4333-b89c-4c47-ac9c-e681a468ed87 97ecbc29-c8b2-4b3c-a597-7b1b89dad5bf" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe15" name="Pipe15" state="OPTIONAL" length="70.85" diameter="DN500" related="Pipe15_ret">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
          <point xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="97ecbc29-c8b2-4b3c-a597-7b1b89dad5bf" name="In" connectedTo="8272611d-3d48-4c30-8558-3afd0ad72639" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="3aae0210-fb29-4622-a6b6-a0a547e8e064" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="95736af2-bcb8-4d69-bd2a-02e162fa08bc"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe16" name="Pipe16" state="OPTIONAL" length="58.89" diameter="DN500" related="Pipe16_ret">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
          <point xsi:type="esdl:Point" lat="51.99978431894982" lon="4.3704450130462655"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="76bcf268-12b4-44eb-b3bb-18d88a387b88" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="d229adee-94ea-44b5-be71-65f27a846d8c"/>
        <port xsi:type="esdl:OutPort" id="fd52d394-5e5c-4ec7-997b-892cbaac7b2f" name="Out" connectedTo="635c064c-ab4e-4b27-8ef1-25203f3e695a" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="9525c017-37ee-4d22-a7ee-eb0d8cc14e4e" name="Joint_9525">
        <geometry xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
        <port xsi:type="esdl:InPort" id="95736af2-bcb8-4d69-bd2a-02e162fa08bc" name="In" connectedTo="3aae0210-fb29-4622-a6b6-a0a547e8e064" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="d229adee-94ea-44b5-be71-65f27a846d8c" name="Out" connectedTo="76bcf268-12b4-44eb-b3bb-18d88a387b88 dbe6a482-6fbe-4f2a-81ef-764d77436da9" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:HeatStorage" id="9ba847b8-4aba-4872-a0af-f7147e469028" name="HeatStorage_9ba8" state="OPTIONAL" volume="800.0">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.999520103655605" lon="4.371501803398133"/>
        <costInformation xsi:type="esdl:CostInformation" id="89b89713-2faa-4da1-b96a-18a1b5bb89e5">
          <investmentCosts xsi:type="esdl:SingleValue" id="fb169372-5692-4b92-9968-98bdaecaaef4" value="800.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" perUnit="CUBIC_METRE" description="Cost in EUR/m3" id="c8edab92-c2f8-4928-86d6-7ca6cd51fd5b"/>
          </investmentCosts>
          <installationCosts xsi:type="esdl:SingleValue" id="f39d9dcb-f6f5-40ed-b11a-704cf6df44a4" value="10000.0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO" description="Cost in EUR" id="7ab6bc15-5a9e-4c60-a2c7-7398c0c4838f"/>
          </installationCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="102314e3-1a27-4f25-b56e-4abb25d12924" name="In" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" connectedTo="dd25ed58-8b3d-4d88-9d80-78af83ac7de0"/>
        <port xsi:type="esdl:OutPort" id="4476a51d-21af-4c26-8d1e-123e614374c3" name="Out" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="6006b878-09d1-42b1-9fb8-4cb074e846ab"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe17" name="Pipe17" state="OPTIONAL" length="60.9" diameter="DN500" related="Pipe17_ret">
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
          <point xsi:type="esdl:Point" lat="51.999520103655605" lon="4.371501803398133"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="dbe6a482-6fbe-4f2a-81ef-764d77436da9" name="In" connectedTo="d229adee-94ea-44b5-be71-65f27a846d8c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="dd25ed58-8b3d-4d88-9d80-78af83ac7de0" name="Out" connectedTo="102314e3-1a27-4f25-b56e-4abb25d12924" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="f06b6967-c06a-4d99-93cd-958afeaa7f23" name="Joint_0602_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99492002276327" lon="4.350150066040208"/>
        <port xsi:type="esdl:InPort" id="ab952659-2df3-4b35-8cb7-05be650bf0e3" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="f72c28d8-e9e2-45e4-8223-e7e4929f46f5 00bee3f2-9e4e-49c3-ba55-821339e5e673"/>
        <port xsi:type="esdl:OutPort" id="723cf4b3-5ec4-46ac-bf30-281fe09c6508" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="37ef6b29-60e3-4114-97c9-ba2f44e57398"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="ac9bdcd6-a3e4-43fb-b387-1363b8e490d7" name="Joint_6a29_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.994695415007946" lon="4.3548106114555685"/>
        <port xsi:type="esdl:InPort" id="5c52acd0-ce3a-4387-b8a2-352d77629014" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="c00f5b2d-9dc3-4ccc-b673-b467740d096f a0e1cda8-56fc-42c7-a2d6-472cc9e258b1"/>
        <port xsi:type="esdl:OutPort" id="618982b0-7170-4e26-91fe-1c12f18ff8bb" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="40dd0489-614f-4fb8-a6c5-3ce89ae79c31 7c29fa4c-3ff4-42dc-9b0c-77977c5e7dd6"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="73b7b08e-9b76-4aef-81cb-7dbc6a12bd0c" name="Joint_dff9_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99281923562559" lon="4.355959726802834"/>
        <port xsi:type="esdl:InPort" id="e00b4135-b983-4d3d-8229-3af4aca5bebd" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="fc67e6d0-268f-48a9-8101-515960118ec6 0ee5bd5f-1f70-492b-9cf3-2bb382967b27"/>
        <port xsi:type="esdl:OutPort" id="4c3cec8c-ea28-4b61-bb9e-72cec8920295" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="c1ae8367-fed0-48c5-b197-b565b8e183a0"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="2806a660-5011-4a52-84f9-39c1078b8e30" name="Joint_35aa_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.98942341528986" lon="4.358033875102766"/>
        <port xsi:type="esdl:InPort" id="164a897b-6f04-46fa-8e23-a2c7cd9a4d6b" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="3bea0831-1a15-4c3f-9e1c-e03cfa294e7e"/>
        <port xsi:type="esdl:OutPort" id="ffac4097-2b29-4ae5-83f0-31878e3c77ea" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="53e00a1c-9796-49f1-a577-97d6507b0cd5 16c78abf-247e-4837-8530-088d688ae9ee"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="01b27747-d882-4ed2-9d96-1a9db7091f2a" name="Joint_b463_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.998285701083724" lon="4.368405699422867"/>
        <port xsi:type="esdl:InPort" id="5e94b3c9-e06c-4fc2-82a6-0b916b1ca84c" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="76c43e4b-2c1d-4eb7-86e8-8d75237b1e01 0fbef1cd-f5ad-49eb-8d20-cbb99bc5187d"/>
        <port xsi:type="esdl:OutPort" id="51815171-b8e7-4237-84b6-f7e95dad51a5" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="d1a16bb5-b60d-4587-b7b3-a9f4412115b5"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="25698c50-438f-4ebf-a0d5-66f79584b55a" name="Joint_c2e0_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99916274034906" lon="4.367924309381006"/>
        <port xsi:type="esdl:InPort" id="aa557ddf-6d51-49ab-ad79-199c059a0d64" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="5ae7ee64-4389-4fad-a4be-fe2eabc35f18 0c0f5579-61ef-4292-b2e2-0af948ef7956"/>
        <port xsi:type="esdl:OutPort" id="e04e87b0-30c6-4e5f-b7d5-e97cd7def19d" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="f84b1708-133f-46a3-a720-fb3508a13b72"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="c15fa256-d5db-45ab-b698-913e2a767df9" name="Joint_e393_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.99876790708756" lon="4.370258747042667"/>
        <port xsi:type="esdl:InPort" id="b7276030-def5-4cad-808c-d04f9870571a" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="f2ad4e1a-3854-4fd8-ab67-2b1684dc7592 ad549583-c1cb-45c7-bc56-e83674eb16be"/>
        <port xsi:type="esdl:OutPort" id="3f654fd7-47b2-49ff-9e26-e9fbab834753" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="378b824d-7bfa-4105-8fe7-9c2b949b8837"/>
      </asset>
      <asset xsi:type="esdl:Joint" id="c042e509-c8c2-4348-b51b-c3c411d06ce3" name="Joint_9525_ret">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lat="51.999369005928855" lon="4.369918301211342"/>
        <port xsi:type="esdl:InPort" id="cea19462-ea2f-4227-a6e5-744db5911264" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="385095a2-a63a-440d-845e-9209f123f2e0 238d1e06-4269-4927-b980-563b581ec1d5"/>
        <port xsi:type="esdl:OutPort" id="f77f6bce-718d-4544-b33f-f85cf472bdd4" name="ret_port" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" connectedTo="3735a3f4-f873-4a1b-b380-f9c0f9bdcea1"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe1_ret" name="Pipe1_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="63.9" diameter="DN500" related="Pipe1">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99492002276327" lon="4.350150066040208"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99480606749879" lon="4.349234857906909"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="37ef6b29-60e3-4114-97c9-ba2f44e57398" name="In_ret" connectedTo="723cf4b3-5ec4-46ac-bf30-281fe09c6508" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="761850a1-7282-420b-a3cc-59b33be2158f" name="Out_ret" connectedTo="3bef437b-1f74-4920-be2c-14d60e9d5e79" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe2_ret" name="Pipe2_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1358.7" diameter="DN500" related="Pipe2">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.992967879465304" lon="4.335468418848538"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.993228830790336" lon="4.335223001954349"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99330810684106" lon="4.336467955058524"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99392249147507" lon="4.339957975709468"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99441795681337" lon="4.343490284295128"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.995957167489706" lon="4.344077374497806"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.9957920186638" lon="4.3450421472109175"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.996531880655006" lon="4.349466099308366"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99492002276327" lon="4.350150066040208"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="85dbd2c0-1016-4e70-b5b6-1c7365664e17" name="In_ret" connectedTo="2de34c49-31dd-4583-a4f4-3ea83b486fe0" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="f72c28d8-e9e2-45e4-8223-e7e4929f46f5" name="Out_ret" connectedTo="ab952659-2df3-4b35-8cb7-05be650bf0e3" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe3_ret" name="Pipe3_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="393.93" diameter="DN500" related="Pipe3">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.994695415007946" lon="4.3548106114555685"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.994629353688985" lon="4.3546064294682"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.994525306914014" lon="4.353487421528576"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.994048009879315" lon="4.350767918332793"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99419169498909" lon="4.350572848784311"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99427096933502" lon="4.35049010343325"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99492002276327" lon="4.350150066040208"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="40dd0489-614f-4fb8-a6c5-3ce89ae79c31" name="In_ret" connectedTo="618982b0-7170-4e26-91fe-1c12f18ff8bb" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="00bee3f2-9e4e-49c3-ba55-821339e5e673" name="Out_ret" connectedTo="ab952659-2df3-4b35-8cb7-05be650bf0e3" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe4_ret" name="Pipe4_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="484.9" diameter="DN500" related="Pipe4">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.9964608676461" lon="4.359204849310848"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99634031041962" lon="4.358874341118289"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99647242791106" lon="4.357662636276866"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99632049276227" lon="4.356760662275853"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.995296568531046" lon="4.357388559599185"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.994695415007946" lon="4.3548106114555685"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="6b720396-8446-4d89-a619-50a22376a298" name="In_ret" connectedTo="2cdce875-65f6-4ce9-b7dd-c6438b24da2e" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="c00f5b2d-9dc3-4ccc-b673-b467740d096f" name="Out_ret" connectedTo="5c52acd0-ce3a-4387-b8a2-352d77629014" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe5_ret" name="Pipe5_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="223.2" diameter="DN500" related="Pipe5">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99281923562559" lon="4.355959726802834"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.994695415007946" lon="4.3548106114555685"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="c1ae8367-fed0-48c5-b197-b565b8e183a0" name="In_ret" connectedTo="4c3cec8c-ea28-4b61-bb9e-72cec8920295" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="a0e1cda8-56fc-42c7-a2d6-472cc9e258b1" name="Out_ret" connectedTo="5c52acd0-ce3a-4387-b8a2-352d77629014" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe6_ret" name="Pipe6_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1690.3" diameter="DN500" related="Pipe6">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.985594550249836" lon="4.3440007630795785"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.98552517176381" lon="4.343034772645288"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.986007515204804" lon="4.343219902738562"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.98719683300048" lon="4.343698652108816"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.98784433718859" lon="4.343444752901676"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99011052812386" lon="4.343446359422575"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99001142596188" lon="4.34421830382353"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99013695533001" lon="4.345291860920478"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99034176564879" lon="4.345228584386799"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99103547105928" lon="4.349083928725807"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.992000034055465" lon="4.348552565812081"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99250212711829" lon="4.351505614554315"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.991986821004126" lon="4.35188916468059"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99246248839698" lon="4.354455838337416"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99281923562559" lon="4.355959726802834"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="32d1b44c-ef38-4ec8-b43d-781862255c42" name="In_ret" connectedTo="2554a536-e0fc-47ba-af67-94be7eaeb643" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="fc67e6d0-268f-48a9-8101-515960118ec6" name="Out_ret" connectedTo="e00b4135-b983-4d3d-8229-3af4aca5bebd" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe7_ret" name="Pipe7_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="403.93" diameter="DN500" related="Pipe7">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.98942341528986" lon="4.358033875102766"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.990665496177705" lon="4.357225150280455"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99250212711829" lon="4.35612974289599"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99281923562559" lon="4.355959726802834"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="53e00a1c-9796-49f1-a577-97d6507b0cd5" name="In_ret" connectedTo="ffac4097-2b29-4ae5-83f0-31878e3c77ea" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="0ee5bd5f-1f70-492b-9cf3-2bb382967b27" name="Out_ret" connectedTo="e00b4135-b983-4d3d-8229-3af4aca5bebd" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe8_ret" name="Pipe8_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="104.18" diameter="DN500" related="Pipe8">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.9889212877054" lon="4.3588733626863565"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.98882218291161" lon="4.358438304656425"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.98942341528986" lon="4.358033875102766"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="41c40bc5-886c-438f-9371-bac4522d661c" name="In_ret" connectedTo="f0fbe6cf-7439-4a57-9137-c4452e3c7dda" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="3bea0831-1a15-4c3f-9e1c-e03cfa294e7e" name="Out_ret" connectedTo="164a897b-6f04-46fa-8e23-a2c7cd9a4d6b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe9_ret" name="Pipe9_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="53.2" diameter="DN500" related="Pipe9">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99916480455774" lon="4.367928468290946"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.999168262107005" lon="4.367938710740932"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.9994879036446" lon="4.368502661385395"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="f84b1708-133f-46a3-a720-fb3508a13b72" name="In_ret" connectedTo="e04e87b0-30c6-4e5f-b7d5-e97cd7def19d" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="1f546307-5d1a-49cc-9af4-f54367be157c" name="Out_ret" connectedTo="8b9b3b28-f224-4642-8b37-f84fcf540c2e" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe10_ret" name="Pipe10_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1823.8" diameter="DN500" related="Pipe10">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.994695415007946" lon="4.3548106114555685"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99654509236514" lon="4.3537362413149445"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.997430268064136" lon="4.354169742296313"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.999464784669065" lon="4.35364311334862"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99957047131696" lon="4.354094227494968"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.00050842938335" lon="4.358068332678131"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.0005612715065" lon="4.358948345623886"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.00082548118665" lon="4.358971042830645"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.00145957805644" lon="4.362342855945026"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.002027615541266" lon="4.364491254204381"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.00184267389578" lon="4.365305791120924"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.00204082562958" lon="4.365993352223803"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="52.00138031643894" lon="4.36656964878008"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.999165217399444" lon="4.367920591275508"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="7c29fa4c-3ff4-42dc-9b0c-77977c5e7dd6" name="In_ret" connectedTo="618982b0-7170-4e26-91fe-1c12f18ff8bb" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="5ae7ee64-4389-4fad-a4be-fe2eabc35f18" name="Out_ret" connectedTo="aa557ddf-6d51-49ab-ad79-199c059a0d64" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe11_ret" name="Pipe11_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="102.7" diameter="DN500" related="Pipe11">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.998285701083724" lon="4.368405699422867"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.999160108482904" lon="4.3679277752889245"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="d1a16bb5-b60d-4587-b7b3-a9f4412115b5" name="In_ret" connectedTo="51815171-b8e7-4237-84b6-f7e95dad51a5" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="0c0f5579-61ef-4292-b2e2-0af948ef7956" name="Out_ret" connectedTo="aa557ddf-6d51-49ab-ad79-199c059a0d64" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe12_ret" name="Pipe12_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="1695.06" diameter="DN500" related="Pipe12">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.98942341528986" lon="4.358033875102766"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.9896414426195" lon="4.358335460597678"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.990599428912915" lon="4.363308048432978"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99140544288403" lon="4.3656512071836415"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99175559197406" lon="4.367015611554548"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99205288622196" lon="4.369055647987936"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.992614436638156" lon="4.371890986540468"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.9964526103122" lon="4.369453529130539"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99698107661307" lon="4.369134268411443"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.998285701083724" lon="4.368405699422867"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="16c78abf-247e-4837-8530-088d688ae9ee" name="In_ret" connectedTo="ffac4097-2b29-4ae5-83f0-31878e3c77ea" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="76c43e4b-2c1d-4eb7-86e8-8d75237b1e01" name="Out_ret" connectedTo="5e94b3c9-e06c-4fc2-82a6-0b916b1ca84c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe13_ret" name="Pipe13_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="137.58" diameter="DN500" related="Pipe13">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99876790708756" lon="4.370258747042667"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.998285701083724" lon="4.368405699422867"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="378b824d-7bfa-4105-8fe7-9c2b949b8837" name="In_ret" connectedTo="3f654fd7-47b2-49ff-9e26-e9fbab834753" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="0fbef1cd-f5ad-49eb-8d20-cbb99bc5187d" name="Out_ret" connectedTo="5e94b3c9-e06c-4fc2-82a6-0b916b1ca84c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe14_ret" name="Pipe14_ret" state="OPTIONAL" innerDiameter="0.4954" outerDiameter="0.8" length="148.28" diameter="DN500" related="Pipe14">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99937396000665" lon="4.3721244417482765"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99922038334009" lon="4.371998986068785"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99876790708756" lon="4.370258747042667"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="0bdc51c5-a626-469a-85ad-bd6802ff5410" name="In_ret" connectedTo="6a4e4835-ddee-4652-9cfa-2c8d49821d6f" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="f2ad4e1a-3854-4fd8-ab67-2b1684dc7592" name="Out_ret" connectedTo="b7276030-def5-4cad-808c-d04f9870571a" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe15_ret" name="Pipe15_ret" state="OPTIONAL" length="70.85" diameter="DN500" related="Pipe15">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.999369005928855" lon="4.369918301211342"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99876790708756" lon="4.370258747042667"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="3735a3f4-f873-4a1b-b380-f9c0f9bdcea1" name="In_ret" connectedTo="f77f6bce-718d-4544-b33f-f85cf472bdd4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="ad549583-c1cb-45c7-bc56-e83674eb16be" name="Out_ret" connectedTo="b7276030-def5-4cad-808c-d04f9870571a" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe16_ret" name="Pipe16_ret" state="OPTIONAL" length="58.89" diameter="DN500" related="Pipe16">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.99987431903982" lon="4.36966321118856"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.999369005928855" lon="4.369918301211342"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="c239c723-07a9-40a6-9df6-9397ab1dcd93" name="In_ret" connectedTo="9d9483df-56a8-4573-9b7b-dd010f2d4c6b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="385095a2-a63a-440d-845e-9209f123f2e0" name="Out_ret" connectedTo="cea19462-ea2f-4227-a6e5-744db5911264" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="Pipe17_ret" name="Pipe17_ret" state="OPTIONAL" length="60.9" diameter="DN500" related="Pipe17">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.9996101037456" lon="4.370718747437219"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lat="51.999369005928855" lon="4.369918301211342"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="6006b878-09d1-42b1-9fb8-4cb074e846ab" name="In_ret" connectedTo="4476a51d-21af-4c26-8d1e-123e614374c3" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="238d1e06-4269-4927-b980-563b581ec1d5" name="Out_ret" connectedTo="cea19462-ea2f-4227-a6e5-744db5911264" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
    </area>
  </instance>
  <energySystemInformation xsi:type="esdl:EnergySystemInformation" id="9d77d097-2ad4-4028-8b65-a3f136507a07">
    <carriers xsi:type="esdl:Carriers" id="82fb7d85-2f43-484a-8730-0c65ea567781">
      <carrier xsi:type="esdl:HeatCommodity" name="Supply" id="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" supplyTemperature="80.0"/>
      <carrier xsi:type="esdl:HeatCommodity" name="Supply_ret" id="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" returnTemperature="50.0"/>
    </carriers>
    <quantityAndUnits xsi:type="esdl:QuantityAndUnits" id="25075c4d-b03e-4395-8e2b-20dc3d31282e">
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" multiplier="MEGA" unit="WATT" description="Power in MW" id="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="ENERGY" multiplier="KILO" unit="WATTHOUR" description="Energy in kWh" id="12c481c0-f81e-49b6-9767-90457684d24a"/>
    </quantityAndUnits>
  </energySystemInformation>
</esdl:EnergySystem>
