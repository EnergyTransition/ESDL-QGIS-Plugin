<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" version="30" id="da06f748-38f6-41b3-998c-c9858ddbe3f0" description="" esdlVersion="v2401" name="Delft_TPS_Delft_with_storage">
  <instance xsi:type="esdl:Instance" id="b5d2f9ba-899f-4ed3-a1a6-468083080c29" name="Untitled Instance">
    <area xsi:type="esdl:Area" id="ab5cb07c-1842-4bb1-872f-480a19feabb5" name="Untitled Area">
      <KPIs xsi:type="esdl:KPIs" id="7d95fac5-7cba-4594-966f-ebec51b3e1c6">
        <kpi xsi:type="esdl:DistributionKPI" name="High level cost breakdown [EUR] (yearly averaged)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="CAPEX" value="2929630.7421477013"/>
            <stringItem xsi:type="esdl:StringItem" label="OPEX" value="3026984.3577904003"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" name="High level cost breakdown [EUR] (30.0 year period)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="CAPEX" value="87888922.26443104"/>
            <stringItem xsi:type="esdl:StringItem" label="OPEX" value="90809530.733712"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" name="Overall cost breakdown [EUR] (yearly averaged)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="Installation" value="81453.13333333333"/>
            <stringItem xsi:type="esdl:StringItem" label="Investment" value="2848177.608814368"/>
            <stringItem xsi:type="esdl:StringItem" label="Variable OPEX" value="230972.56581579248"/>
            <stringItem xsi:type="esdl:StringItem" label="Fixed OPEX" value="2796011.791974608"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" name="Overall cost breakdown [EUR] (30.0 year period)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="Installation" value="2443594.0"/>
            <stringItem xsi:type="esdl:StringItem" label="Investment" value="85445328.26443104"/>
            <stringItem xsi:type="esdl:StringItem" label="Variable OPEX" value="6929176.974473774"/>
            <stringItem xsi:type="esdl:StringItem" label="Fixed OPEX" value="83880353.75923823"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" name="CAPEX breakdown [EUR] (30.0 year period)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="HeatingDemand"/>
            <stringItem xsi:type="esdl:StringItem" label="GeothermalSource" value="12229572.502240127"/>
            <stringItem xsi:type="esdl:StringItem" label="ResidualHeatSource" value="44103191.7402622"/>
            <stringItem xsi:type="esdl:StringItem" label="Pipe" value="22381797.051999997"/>
            <stringItem xsi:type="esdl:StringItem" label="ATES" value="8733594.0"/>
            <stringItem xsi:type="esdl:StringItem" label="HeatStorage" value="440766.96992873366"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" name="OPEX breakdown [EUR] (yearly averaged)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="GeothermalSource" value="973223.1414010529"/>
            <stringItem xsi:type="esdl:StringItem" label="ResidualHeatSource" value="1953521.216389347"/>
            <stringItem xsi:type="esdl:StringItem" label="ATES" value="100240.0"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" name="OPEX breakdown [EUR] (30.0 year period)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="GeothermalSource" value="29196694.24203159"/>
            <stringItem xsi:type="esdl:StringItem" label="ResidualHeatSource" value="58605636.49168041"/>
            <stringItem xsi:type="esdl:StringItem" label="ATES" value="3007200.0"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" name="Energy production [Wh] (yearly averaged)">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="ENERGY" unit="WATTHOUR"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="GeothermalSource_9684" value="77460431838.81638"/>
            <stringItem xsi:type="esdl:StringItem" label="WarmteLinQ" value="9506462767.269968"/>
          </distribution>
        </kpi>
      </KPIs>
      <asset xsi:type="esdl:HeatingDemand" power="15000000.0" name="Buitenhof" id="a11c72f9-a5e8-4e33-9504-7a44a29b9861">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.336284399032594" lat="51.99287787937531"/>
        <port xsi:type="esdl:InPort" id="abcec1a4-5a73-460f-bec5-a8a4eaf6e210" name="In" connectedTo="7e5de7de-014a-42a2-846a-b7f5814043a4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" multiplier="14.0" endDate="2019-12-31T22:00:00.000000+0000" field="SpaceHeat&amp;HotWater_PowerProfile_2000_2010" measurement="Space Heat default profiles" database="energy_profiles" startDate="2018-12-31T23:00:00.000000+0000" id="b874a903-cf1d-430d-84d1-0d37f7f732da" filters="" host="https://profiles.warmingup.info">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="2de34c49-31dd-4583-a4f4-3ea83b486fe0" name="Out" connectedTo="04cb1aaa-9142-400a-9dea-2b8fd7a61f86" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="18bec36c-361e-45d7-b710-222d59b93a68" filters="&quot;assetId&quot;='a11c72f9-a5e8-4e33-9504-7a44a29b9861'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="a178f687-b167-4116-b841-348ca6cd0bdc" filters="&quot;assetId&quot;='a11c72f9-a5e8-4e33-9504-7a44a29b9861'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" power="12500000.0" name="Voorhof" id="8cf7ab21-57c6-4cbe-bb09-c85dad625d58">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.360003173351289" lat="51.9963708675561"/>
        <port xsi:type="esdl:InPort" id="f2a3d85d-8ffd-417f-8318-44733cde25ac" name="In" connectedTo="2ad472b1-9206-4cdb-8868-773a8c17e010" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" multiplier="11.0" endDate="2019-12-31T22:00:00.000000+0000" field="SpaceHeat&amp;HotWater_PowerProfile_1900_2000" measurement="Space Heat default profiles" database="energy_profiles" startDate="2018-12-31T23:00:00.000000+0000" id="c818b979-ec9d-4308-af6d-da31725fdb87" filters="" host="https://profiles.warmingup.info">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="2cdce875-65f6-4ce9-b7dd-c6438b24da2e" name="Out" connectedTo="c77c9877-1d64-4695-a876-5a730f6e0b5e" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="43bda053-8528-4b88-8405-11e0dac537de" filters="&quot;assetId&quot;='8cf7ab21-57c6-4cbe-bb09-c85dad625d58'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="2bb43f91-c5ad-4904-a587-595d4e619213" filters="&quot;assetId&quot;='8cf7ab21-57c6-4cbe-bb09-c85dad625d58'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" power="10000000.0" name="Tanthof Oost" id="5c8d8519-4f57-475f-977d-103eb34a05f4">
        <geometry xsi:type="esdl:Point" lat="51.988831287615405" lon="4.359710812568665"/>
        <port xsi:type="esdl:InPort" id="e80fdb9d-52ee-4410-8097-0ae5df11f0ef" name="In" connectedTo="204913ef-b187-4738-8470-e59e7f6a9714" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" multiplier="9.0" endDate="2019-12-31T22:00:00.000000+0000" field="SpaceHeat&amp;HotWater_PowerProfile_1900_2000" measurement="Space Heat default profiles" database="energy_profiles" startDate="2018-12-31T23:00:00.000000+0000" id="de3378f7-4d12-4d9c-911b-db515083e2a4" filters="" host="https://profiles.warmingup.info">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="f0fbe6cf-7439-4a57-9137-c4452e3c7dda" name="Out" connectedTo="288536a9-3fcf-4511-a182-68ad85d8ae20" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="52ef2cd3-ff24-49fa-b4d7-5b9ac74deb19" filters="&quot;assetId&quot;='5c8d8519-4f57-475f-977d-103eb34a05f4'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="d5dcf965-26b6-4319-9171-62a35b94a8a3" filters="&quot;assetId&quot;='5c8d8519-4f57-475f-977d-103eb34a05f4'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" power="15000000.0" name="Tanthof West" id="9a85a5a3-d9e6-46a5-ad93-b82bae94a610">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.34485673904419" lat="51.98550455015984"/>
        <port xsi:type="esdl:InPort" id="9de82a78-c855-4870-83e8-eb0b1e14ebfb" name="In" connectedTo="f9a34d85-09b6-4027-bfa0-460e81c71af6" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" multiplier="12.0" endDate="2019-12-31T22:00:00.000000+0000" field="SpaceHeat&amp;HotWater_PowerProfile_1900_2000" measurement="Space Heat default profiles" database="energy_profiles" startDate="2018-12-31T23:00:00.000000+0000" id="ba1039b5-a536-4eeb-8b67-7c298ce85e47" filters="" host="https://profiles.warmingup.info">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="2554a536-e0fc-47ba-af67-94be7eaeb643" name="Out" connectedTo="54b62f6a-3615-4acb-9216-6132f84fd111" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="89a9cfcb-9c66-4cce-8231-456e9b906615" filters="&quot;assetId&quot;='9a85a5a3-d9e6-46a5-ad93-b82bae94a610'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="387823e2-9e09-4c46-94ca-8bee4fccd5eb" filters="&quot;assetId&quot;='9a85a5a3-d9e6-46a5-ad93-b82bae94a610'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" power="10000000.0" name="TUDelft" id="79d559de-54f2-40b9-af9a-c62f499db523">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.372908622026444" lat="51.99928395991665"/>
        <port xsi:type="esdl:InPort" id="009d4384-b264-4b8c-9b1b-6526e17b065b" name="In" connectedTo="94f97ff2-e7d4-4282-a64d-2e096030a85f" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" multiplier="10.0" endDate="2019-12-31T22:00:00.000000+0000" field="SpaceHeat&amp;HotWater_PowerProfile_2000_2010" measurement="Space Heat default profiles" database="energy_profiles" startDate="2018-12-31T23:00:00.000000+0000" id="812bdd68-4c7f-4157-ace4-cabeba622024" filters="" host="https://profiles.warmingup.info">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="6a4e4835-ddee-4652-9cfa-2c8d49821d6f" name="Out" connectedTo="df4e1451-e90d-41ef-ba45-cbc35016fc45" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="d826801b-d971-4837-b065-eb8bfe924726" filters="&quot;assetId&quot;='79d559de-54f2-40b9-af9a-c62f499db523'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="f7daf6c4-a785-4b02-9a4c-33cf066edc66" filters="&quot;assetId&quot;='79d559de-54f2-40b9-af9a-c62f499db523'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:GeothermalSource" power="8992332.722235387" name="GeothermalSource_9684" id="9684c4fc-df93-4ead-8c10-b7b84eef895b">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.369286298751832" lat="51.9993979035546"/>
        <costInformation xsi:type="esdl:CostInformation" id="1a7f44ed-9928-4018-ae89-93fc26006857">
          <investmentCosts xsi:type="esdl:SingleValue" value="1360000.0" id="deeec39b-f982-47d7-94d8-506a1369832d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MW" id="c27d23a2-65ea-46d8-af4e-23dbb5aa31a1" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </investmentCosts>
          <fixedMaintenanceCosts xsi:type="esdl:SingleValue" value="91000.0" id="79301677-cc69-4f1b-a257-ff4532af506e">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MW" id="d8c9c99e-0ad4-42ce-b3b4-1b059b849e1b" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </fixedMaintenanceCosts>
          <variableOperationalCosts xsi:type="esdl:SingleValue" value="2.0" id="cc9a45bd-ad00-46b6-98de-2f49b2bd4ca9">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MWh" id="06dcc290-0b6e-4a29-893a-8fea9b6c621c" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATTHOUR" unit="EURO"/>
          </variableOperationalCosts>
        </costInformation>
        <port xsi:type="esdl:OutPort" id="fa77af71-df5c-4ad8-9a1b-c6a68c6d87de" name="Out" connectedTo="2b78d35e-c5f0-4248-9e5b-d2e88bc02985" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="132046ec-8fe7-40a6-89c4-5a38e2900c54" filters="&quot;assetId&quot;='9684c4fc-df93-4ead-8c10-b7b84eef895b'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="7db847d3-cdd0-4c2f-a46b-89408571bc94" filters="&quot;assetId&quot;='9684c4fc-df93-4ead-8c10-b7b84eef895b'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
        <port xsi:type="esdl:InPort" id="8b9b3b28-f224-4642-8b37-f84fcf540c2e" name="In" connectedTo="5c540dec-c511-4d9f-8788-ae0d9caf5bfa" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:ResidualHeatSource" power="29335461.160174806" name="WarmteLinQ" id="49c218d4-f760-4ec5-87ac-025edb5b7ade">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.350041449069978" lat="51.994716067408795"/>
        <costInformation xsi:type="esdl:CostInformation" id="4e42c17c-099f-4502-97a5-f61a1eb85fff">
          <variableOperationalCosts xsi:type="esdl:SingleValue" value="8.0" id="2b0e678f-609e-4c81-840b-570238b136be">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MWh" id="49989bd5-6da8-4c63-8335-05999f98cb40" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATTHOUR" unit="EURO"/>
          </variableOperationalCosts>
          <fixedMaintenanceCosts xsi:type="esdl:SingleValue" value="29000.0" id="6421b892-5d24-4e58-a835-ffdc7ee177e8">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MW" id="b2efb396-b4a9-448f-a0cb-af4cc7f65496" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </fixedMaintenanceCosts>
          <investmentCosts xsi:type="esdl:SingleValue" value="1500.0" id="e7c2afa1-9c98-4782-a333-70e6e88450ff">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/kW" id="567edf19-ed77-4ea3-ba9f-aa0fa02714d4" perMultiplier="KILO" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </investmentCosts>
          <installationCosts xsi:type="esdl:SingleValue" value="100000.0" id="27925fa4-a569-47ab-bd3c-96582aced86e">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" unit="EURO" physicalQuantity="COST" description="Cost in EUR" id="f3841943-2eac-4042-a9e1-0cab7c53634b"/>
          </installationCosts>
          <fixedOperationalCosts xsi:type="esdl:SingleValue" value="35.0" id="a2ccb243-24ff-4e8f-b9eb-231061a5dc6c">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/kW" id="cccd7a17-cf1b-42ab-968d-4a08245b7691" perMultiplier="KILO" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </fixedOperationalCosts>
        </costInformation>
        <port xsi:type="esdl:OutPort" id="577714a4-c560-4b64-a70e-09bf12a65b1c" name="Out" connectedTo="479a2393-d053-4a67-bc54-ea7ee755df37" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="6611ba0f-a8c8-43e1-b47e-5ce0f4b07c37" filters="&quot;assetId&quot;='49c218d4-f760-4ec5-87ac-025edb5b7ade'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="54cb0456-4386-49f0-b384-55b8909f0637" filters="&quot;assetId&quot;='49c218d4-f760-4ec5-87ac-025edb5b7ade'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
        <port xsi:type="esdl:InPort" id="3bef437b-1f74-4920-be2c-14d60e9d5e79" name="In" connectedTo="6c8351f3-e1fc-492c-bb40-ebd9590ea84c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_0602" id="0602f235-45dc-47f7-9e7b-7ca06a04cbef">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.350956082344056" lat="51.99483002267327"/>
        <port xsi:type="esdl:InPort" id="52ab4605-e440-4362-8b6a-1da389276935" name="In" connectedTo="f67a61ad-623d-4280-b28a-936e51978630" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="149aacff-a165-4d36-af77-fbb1c5c93ae4" name="Out" connectedTo="1dcbfe8e-c388-46f4-b247-ad34ecbf7c42 bbf4b6d0-6840-48b2-825c-dd606c2be162" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.56" name="Pipe1" diameter="DN400" innerDiameter="0.3938" length="63.9" id="Pipe1" related="Pipe1_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="74d84321-1767-4cec-b6e7-b90c06020400"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0711">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="95012cd9-7648-4df5-8c83-74dc73bc16ba"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0057">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="1392ee3f-34f6-4c8e-ab0e-635b9d7ec9be"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lat="51.994716067408795" lon="4.350041449069978"/>
          <point xsi:type="esdl:Point" lat="51.99483002267327" lon="4.350956082344056"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="e133f20c-69af-493a-8284-37f8c6a3de0d">
          <investmentCosts xsi:type="esdl:SingleValue" value="2840.6" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="479a2393-d053-4a67-bc54-ea7ee755df37" name="In" connectedTo="577714a4-c560-4b64-a70e-09bf12a65b1c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="f67a61ad-623d-4280-b28a-936e51978630" name="Out" connectedTo="52ab4605-e440-4362-8b6a-1da389276935" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="3aec1e0c-c2b1-4587-8ff6-87f4951d315c" filters="&quot;assetId&quot;='Pipe1'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="9e0d6604-8c6e-4bf3-b5bf-7f27d6e70188" filters="&quot;assetId&quot;='Pipe1'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="7096e91f-f0de-4d9a-9a6e-d6ef4cce4abf" filters="&quot;assetId&quot;='Pipe1'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe2" diameter="DN250" innerDiameter="0.263" length="1358.7" id="Pipe2" related="Pipe2_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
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
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="0d01156b-596d-4998-a6c6-e58416fc9213">
          <investmentCosts xsi:type="esdl:SingleValue" value="1630.7" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="1dcbfe8e-c388-46f4-b247-ad34ecbf7c42" name="In" connectedTo="149aacff-a165-4d36-af77-fbb1c5c93ae4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="7e5de7de-014a-42a2-846a-b7f5814043a4" name="Out" connectedTo="abcec1a4-5a73-460f-bec5-a8a4eaf6e210" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="f18c33a4-1940-4bea-9f68-e7848471b825" filters="&quot;assetId&quot;='Pipe2'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="169f9c47-2221-4d77-9a14-bcf694549d13" filters="&quot;assetId&quot;='Pipe2'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="b2aae345-ec35-4c6f-a8e9-4dd598e59609" filters="&quot;assetId&quot;='Pipe2'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe3" diameter="DN250" innerDiameter="0.263" length="393.93" id="Pipe3" related="Pipe3_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99483002267327" lon="4.350956082344056"/>
          <point xsi:type="esdl:Point" lat="51.99418096924502" lon="4.351299405097962"/>
          <point xsi:type="esdl:Point" lat="51.99410169489909" lon="4.351382553577424"/>
          <point xsi:type="esdl:Point" lat="51.99395800978932" lon="4.351578354835511"/>
          <point xsi:type="esdl:Point" lat="51.994435306824016" lon="4.354295432567597"/>
          <point xsi:type="esdl:Point" lat="51.99453935359899" lon="4.3554139137268075"/>
          <point xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="526493c7-72b6-40fc-a63c-acb830ceb630">
          <investmentCosts xsi:type="esdl:SingleValue" value="1630.7" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="bbf4b6d0-6840-48b2-825c-dd606c2be162" name="In" connectedTo="149aacff-a165-4d36-af77-fbb1c5c93ae4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="0dd107f2-c1fd-4288-baeb-2f3c8271d781" name="Out" connectedTo="6c855627-c430-48d7-a6c5-fd9743525713" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="db4e7392-c928-4855-aaad-313fb0a2e94e" filters="&quot;assetId&quot;='Pipe3'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="e6a1344a-fdb9-427c-ad93-9d21e37bbad4" filters="&quot;assetId&quot;='Pipe3'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="2bee4fa6-e446-4624-b193-434ed39ef482" filters="&quot;assetId&quot;='Pipe3'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe4" diameter="DN250" innerDiameter="0.263" length="484.9" id="Pipe4" related="Pipe4_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
          <point xsi:type="esdl:Point" lat="51.99520656844105" lon="4.358192682266236"/>
          <point xsi:type="esdl:Point" lat="51.996230492672275" lon="4.357559680938722"/>
          <point xsi:type="esdl:Point" lat="51.99638242782106" lon="4.3584609031677255"/>
          <point xsi:type="esdl:Point" lat="51.99625031032962" lon="4.359673261642457"/>
          <point xsi:type="esdl:Point" lat="51.9963708675561" lon="4.360003173351289"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="526493c7-72b6-40fc-a63c-acb830ceb630">
          <investmentCosts xsi:type="esdl:SingleValue" value="1630.7" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="964df08b-9382-4fdf-8702-20f76758b8df" name="In" connectedTo="49117fc6-1ec2-4a7c-b432-78fabbe33029" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="2ad472b1-9206-4cdb-8868-773a8c17e010" name="Out" connectedTo="f2a3d85d-8ffd-417f-8318-44733cde25ac" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="4255d2a9-8b6e-45de-80f0-9bf930453b34" filters="&quot;assetId&quot;='Pipe4'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="8c9ec74c-9a20-4cc2-9277-171d3fc3586e" filters="&quot;assetId&quot;='Pipe4'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="7c468f57-53c4-4190-b125-d4ea402fa583" filters="&quot;assetId&quot;='Pipe4'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_6a29" id="6a29891f-6712-4675-af74-72a2da1ae999">
        <geometry xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
        <port xsi:type="esdl:InPort" id="6c855627-c430-48d7-a6c5-fd9743525713" name="In" connectedTo="0dd107f2-c1fd-4288-baeb-2f3c8271d781" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="49117fc6-1ec2-4a7c-b432-78fabbe33029" name="Out" connectedTo="964df08b-9382-4fdf-8702-20f76758b8df 52d841d7-c0d3-45bf-adb9-e26d81b0f49d" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.25" name="Pipe5" diameter="DN150" innerDiameter="0.1603" length="223.2" id="Pipe5" related="Pipe5_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.004">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="fa85538e-ebfa-4bce-8386-04980e793e18"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.03725">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="3bafa031-f40f-42fc-b409-e35fffe5f457"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0036">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="893337e3-58f1-4fb4-8c25-68d71b11fb71"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99460541491795" lon="4.355617761611939"/>
          <point xsi:type="esdl:Point" lat="51.99272923553559" lon="4.356776475906373"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="439a7891-9620-4d6f-9634-9a68cbdf226c">
          <investmentCosts xsi:type="esdl:SingleValue" value="1126.4" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="52d841d7-c0d3-45bf-adb9-e26d81b0f49d" name="In" connectedTo="49117fc6-1ec2-4a7c-b432-78fabbe33029" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="b53856b1-ed70-4798-b319-6d19285faf0b" name="Out" connectedTo="b70e4357-f83c-411c-9398-5788de26844b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="b229f58a-8868-4998-b872-bc0b35bc136d" filters="&quot;assetId&quot;='Pipe5'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="00922c71-e5d3-4911-973c-e739ae3b33a1" filters="&quot;assetId&quot;='Pipe5'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="30b6b579-81de-4052-a343-8b20d8592c4f" filters="&quot;assetId&quot;='Pipe5'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_dff9" id="dff991c2-f10a-4f0b-a96c-eac64ffc9fa5">
        <geometry xsi:type="esdl:Point" lat="51.99272923553559" lon="4.356776475906373"/>
        <port xsi:type="esdl:InPort" id="b70e4357-f83c-411c-9398-5788de26844b" name="In" connectedTo="b53856b1-ed70-4798-b319-6d19285faf0b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="722edfd1-7ad4-473c-aba3-134b5b59a729" name="Out" connectedTo="a3e6d19a-77fb-4de9-82c4-8f699fb96e65 edd0ab42-3adc-4d41-9c7e-f40f9ae1c079" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe6" diameter="DN250" innerDiameter="0.263" length="1690.3" id="Pipe6" related="Pipe6_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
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
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="f5f69d21-ea71-4559-b777-4bd90df73f82">
          <investmentCosts xsi:type="esdl:SingleValue" value="1630.7" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="edd0ab42-3adc-4d41-9c7e-f40f9ae1c079" name="In" connectedTo="722edfd1-7ad4-473c-aba3-134b5b59a729" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="f9a34d85-09b6-4027-bfa0-460e81c71af6" name="Out" connectedTo="9de82a78-c855-4870-83e8-eb0b1e14ebfb" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="81faf7ac-98a5-4757-bb15-3879dab98ca9" filters="&quot;assetId&quot;='Pipe6'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="71e91c2a-4124-42b7-82c5-384fa9d7e1c3" filters="&quot;assetId&quot;='Pipe6'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="37d1ebc6-9d83-4212-abac-0b07a43c0d89" filters="&quot;assetId&quot;='Pipe6'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe7" diameter="DN200" innerDiameter="0.2101" length="403.93" id="Pipe7" related="Pipe7_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99272923553559" lon="4.356776475906373"/>
          <point xsi:type="esdl:Point" lat="51.992412127028295" lon="4.356948137283326"/>
          <point xsi:type="esdl:Point" lat="51.99057549608771" lon="4.358053207397462"/>
          <point xsi:type="esdl:Point" lat="51.989333415199866" lon="4.358868598937989"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="439a7891-9620-4d6f-9634-9a68cbdf226c">
          <investmentCosts xsi:type="esdl:SingleValue" value="1355.3" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="a3e6d19a-77fb-4de9-82c4-8f699fb96e65" name="In" connectedTo="722edfd1-7ad4-473c-aba3-134b5b59a729" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="3f4cfc75-908d-4cbd-a268-3e455ccbfc2a" name="Out" connectedTo="c37bb2ed-d06d-454b-863e-a899b063f965" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="a32245f5-3b34-4409-b482-c56580a36fdc" filters="&quot;assetId&quot;='Pipe7'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="b012a0b2-2cc9-4b34-8aad-35f31497a317" filters="&quot;assetId&quot;='Pipe7'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="254f4e66-69d2-44a4-b3af-7a1dfa19f39d" filters="&quot;assetId&quot;='Pipe7'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe8" diameter="DN200" innerDiameter="0.2101" length="104.18" id="Pipe8" related="Pipe8_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.989333415199866" lon="4.358868598937989"/>
          <point xsi:type="esdl:Point" lat="51.988732182821614" lon="4.359276294708253"/>
          <point xsi:type="esdl:Point" lat="51.988831287615405" lon="4.359710812568665"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="439a7891-9620-4d6f-9634-9a68cbdf226c">
          <investmentCosts xsi:type="esdl:SingleValue" value="1355.3" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="c525a3e2-b021-484d-9e45-062e371b4d03" name="In" connectedTo="7c3ee187-3368-4672-bf37-f890454abf1b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="204913ef-b187-4738-8470-e59e7f6a9714" name="Out" connectedTo="e80fdb9d-52ee-4410-8097-0ae5df11f0ef" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="c718ab52-9920-4649-a55d-6ffb3c3b37d8" filters="&quot;assetId&quot;='Pipe8'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="a469a816-6e8d-4f5e-8f25-90286cb9cf33" filters="&quot;assetId&quot;='Pipe8'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="dee97eb9-3c79-47e1-b09f-c57929819fd3" filters="&quot;assetId&quot;='Pipe8'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_35aa" id="35aaffb9-9664-49ca-ac6e-230e4c5a2ef7">
        <geometry xsi:type="esdl:Point" lat="51.989333415199866" lon="4.358868598937989"/>
        <port xsi:type="esdl:InPort" id="c37bb2ed-d06d-454b-863e-a899b063f965" name="In" connectedTo="3f4cfc75-908d-4cbd-a268-3e455ccbfc2a fd13043b-7aa5-42ee-9804-fde0d8380177" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="7c3ee187-3368-4672-bf37-f890454abf1b" name="Out" connectedTo="c525a3e2-b021-484d-9e45-062e371b4d03" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe9" diameter="DN200" innerDiameter="0.2101" length="53.2" id="Pipe9" related="Pipe9_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.9993979035546" lon="4.369286298751832"/>
          <point xsi:type="esdl:Point" lat="51.99907826201701" lon="4.368723873049022"/>
          <point xsi:type="esdl:Point" lat="51.999074804467746" lon="4.368713647127152"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="2b31fbcd-64ee-421c-b50e-ef95d8369821">
          <investmentCosts xsi:type="esdl:SingleValue" value="1355.3" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="2b78d35e-c5f0-4248-9e5b-d2e88bc02985" name="In" connectedTo="fa77af71-df5c-4ad8-9a1b-c6a68c6d87de" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="5229a3e7-7b3d-483e-8860-b81d703356dc" name="Out" connectedTo="2ff91621-5f74-4bf1-baf2-e843907ee452" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="ca43580a-786d-416b-8fa2-8540ebac5056" filters="&quot;assetId&quot;='Pipe9'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="60be6bd6-9f12-47bb-a2b9-97b4b6c9d382" filters="&quot;assetId&quot;='Pipe9'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="95e103a7-157e-4f92-8c92-75d8b260dba4" filters="&quot;assetId&quot;='Pipe9'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe11" diameter="DN200" innerDiameter="0.2101" length="102.7" id="Pipe11" related="Pipe11_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99907010839291" lon="4.368712976574899"/>
          <point xsi:type="esdl:Point" lat="51.998195700993726" lon="4.369195103645326"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="2b31fbcd-64ee-421c-b50e-ef95d8369821">
          <investmentCosts xsi:type="esdl:SingleValue" value="1355.3" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="1343b0ed-fafc-4677-9e5f-e38b13a73017" name="In" connectedTo="0def0a64-c010-4ef8-9834-b152e7e85884" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="978d0d30-b56b-4b2b-85d1-187585acc6c0" name="Out" connectedTo="8cc49167-e8ac-4063-ace2-7715b7e4c7e9" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="61112bb6-ebe7-4e8e-bea1-0a40988762ea" filters="&quot;assetId&quot;='Pipe11'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="1f9bfe09-109a-4a21-9b72-d91b72562bc9" filters="&quot;assetId&quot;='Pipe11'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="b52d2386-6c39-4daa-b350-66b30a29b340" filters="&quot;assetId&quot;='Pipe11'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe12" diameter="DN250" innerDiameter="0.263" length="1695.06" id="Pipe12" related="Pipe12_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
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
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="2b31fbcd-64ee-421c-b50e-ef95d8369821">
          <investmentCosts xsi:type="esdl:SingleValue" value="1630.7" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="8d148f66-5ee2-4b70-9d2c-e6038be94ada" name="In" connectedTo="c264080b-5f9b-4bad-bd85-9f963dae742b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="fd13043b-7aa5-42ee-9804-fde0d8380177" name="Out" connectedTo="c37bb2ed-d06d-454b-863e-a899b063f965" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="e1054c3d-51e1-442c-9707-04ac99790249" filters="&quot;assetId&quot;='Pipe12'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="cb86acbb-8136-42a2-b59e-4e8e2159fa9c" filters="&quot;assetId&quot;='Pipe12'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="c1b6f468-fcb6-4a4c-ac16-2c644bbe5c5b" filters="&quot;assetId&quot;='Pipe12'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_b463" id="b4633ecb-cda5-4343-9d51-af350a9c331b">
        <geometry xsi:type="esdl:Point" lat="51.998195700993726" lon="4.369195103645326"/>
        <port xsi:type="esdl:InPort" id="8cc49167-e8ac-4063-ace2-7715b7e4c7e9" name="In" connectedTo="978d0d30-b56b-4b2b-85d1-187585acc6c0" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="c264080b-5f9b-4bad-bd85-9f963dae742b" name="Out" connectedTo="8d148f66-5ee2-4b70-9d2c-e6038be94ada dae970c0-5471-4ff2-8da5-802856320750" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_c2e0" id="c2e017f0-3abb-40c5-8407-cfbe0ec2c947">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.368709498085082" lat="51.99907274025906"/>
        <port xsi:type="esdl:InPort" id="2ff91621-5f74-4bf1-baf2-e843907ee452" name="In" connectedTo="5229a3e7-7b3d-483e-8860-b81d703356dc" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="0def0a64-c010-4ef8-9834-b152e7e85884" name="Out" connectedTo="1343b0ed-fafc-4677-9e5f-e38b13a73017" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:ATES" maxDischargeRate="8000000.0" maxChargeRate="8000000.0" name="ATES_fe78" id="fe7869ed-0124-4fd9-acf4-2673e25e13d8">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.3704450130462655" lat="51.99978431894982"/>
        <costInformation xsi:type="esdl:CostInformation" id="70cfe146-fb30-45a4-a093-bd5c4936aee1">
          <investmentCosts xsi:type="esdl:SingleValue" value="800000.0" id="d89c613f-87e0-4e20-8639-37d912c8feb0">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MW" id="2db8c10e-9145-4d95-b9b8-963a72e1c4c5" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </investmentCosts>
          <fixedMaintenanceCosts xsi:type="esdl:SingleValue" value="9946.0" id="4f2b83c8-7380-4001-9f9d-c44f8424c1a5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MW" id="e7f0ff2a-dcae-4984-9fe8-99e2a0454ed1" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </fixedMaintenanceCosts>
          <installationCosts xsi:type="esdl:SingleValue" value="2333594.0" id="3c1e8f3e-45de-4e4f-b19b-a9cb6c840e54">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" unit="EURO" physicalQuantity="COST" description="Cost in EUR" id="352fe512-eb0c-463c-afa0-b342674be3c0"/>
          </installationCosts>
          <fixedOperationalCosts xsi:type="esdl:SingleValue" value="2584.0" id="a1dea600-02af-45ed-9e24-312619ebd7a5">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/MW" id="334e152a-219e-482a-b139-4ccc02c8a1d7" perMultiplier="MEGA" physicalQuantity="COST" perUnit="WATT" unit="EURO"/>
          </fixedOperationalCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="635c064c-ab4e-4b27-8ef1-25203f3e695a" name="In" connectedTo="fd52d394-5e5c-4ec7-997b-892cbaac7b2f" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="9d9483df-56a8-4573-9b7b-dd010f2d4c6b" name="Out" connectedTo="0ca59c9d-ad1b-424d-885a-a5ef8657356a" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="3458286c-73eb-4eb5-9791-c2adc589c23e" filters="&quot;assetId&quot;='fe7869ed-0124-4fd9-acf4-2673e25e13d8'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="96b1b89e-1e9f-4565-8dbe-a34a54e4cc9f" filters="&quot;assetId&quot;='fe7869ed-0124-4fd9-acf4-2673e25e13d8'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe13" diameter="DN200" innerDiameter="0.2101" length="137.58" id="Pipe13" related="Pipe13_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.998195700993726" lon="4.369195103645326"/>
          <point xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="5ab69aac-efed-4ade-8dd3-96720cd2a96f">
          <investmentCosts xsi:type="esdl:SingleValue" value="1355.3" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="dae970c0-5471-4ff2-8da5-802856320750" name="In" connectedTo="c264080b-5f9b-4bad-bd85-9f963dae742b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="9f7c58fc-73b3-44eb-8db2-678287121fc4" name="Out" connectedTo="d1dc4544-73df-4689-b183-87a57224e015" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="90eb6b35-2447-40e3-aaf7-81d0e1876efb" filters="&quot;assetId&quot;='Pipe13'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="f9444873-64c9-42ef-97f2-2fea6785c354" filters="&quot;assetId&quot;='Pipe13'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="1ee062c7-fa4b-4d8f-981c-2630d4d3ffbb" filters="&quot;assetId&quot;='Pipe13'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe14" diameter="DN200" innerDiameter="0.2101" length="148.28" id="Pipe14" related="Pipe14_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
          <point xsi:type="esdl:Point" lat="51.99913038325009" lon="4.372783899307252"/>
          <point xsi:type="esdl:Point" lat="51.99928395991665" lon="4.372908622026444"/>
        </geometry>
        <dataSource xsi:type="esdl:DataSource" attribution="https://www.logstor.com/media/6506/product-catalogue-uk-202003.pdf" name="Logstor Product Catalogue Version 2020.03"/>
        <costInformation xsi:type="esdl:CostInformation" id="5ab69aac-efed-4ade-8dd3-96720cd2a96f">
          <investmentCosts xsi:type="esdl:SingleValue" value="1355.3" name="Combined investment and installation costs" id="1b0e8f56-b993-4135-ab6b-7e96da963344">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Costs in EUR/m" unit="EURO" physicalQuantity="COST" perUnit="METRE" id="6be7a1d2-545f-4d47-9138-818cc03c63f1"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="8fde4333-b89c-4c47-ac9c-e681a468ed87" name="In" connectedTo="8272611d-3d48-4c30-8558-3afd0ad72639" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="94f97ff2-e7d4-4282-a64d-2e096030a85f" name="Out" connectedTo="009d4384-b264-4b8c-9b1b-6526e17b065b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="83927603-0db5-4992-9aba-3f435204e420" filters="&quot;assetId&quot;='Pipe14'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="54ea5391-4e14-4a7b-8119-ef2c9e3dd7d3" filters="&quot;assetId&quot;='Pipe14'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="9004697c-74c7-4340-ae3d-b47ca96df341" filters="&quot;assetId&quot;='Pipe14'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_e393" id="e393baab-5f43-4f69-bf6e-d10bbbb0a0ef">
        <geometry xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
        <port xsi:type="esdl:InPort" id="d1dc4544-73df-4689-b183-87a57224e015" name="In" connectedTo="9f7c58fc-73b3-44eb-8db2-678287121fc4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="8272611d-3d48-4c30-8558-3afd0ad72639" name="Out" connectedTo="8fde4333-b89c-4c47-ac9c-e681a468ed87 97ecbc29-c8b2-4b3c-a597-7b1b89dad5bf" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.45" name="Pipe15" diameter="DN300" innerDiameter="0.3127" length="70.85" id="Pipe15" related="Pipe15_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0056">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="f4cee538-cc3b-4809-bd66-979f2ce9649b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.05785">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="e4c0350c-cd79-45b4-a45c-6259c750b478"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0052">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="9a97f588-10fe-4a34-b0f2-277862151763"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.998677906997564" lon="4.3710458278656015"/>
          <point xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="97ecbc29-c8b2-4b3c-a597-7b1b89dad5bf" name="In" connectedTo="8272611d-3d48-4c30-8558-3afd0ad72639" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="3aae0210-fb29-4622-a6b6-a0a547e8e064" name="Out" connectedTo="95736af2-bcb8-4d69-bd2a-02e162fa08bc" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="4d89ce06-ef2e-412c-81fc-35091095ba7f" filters="&quot;assetId&quot;='Pipe15'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="84320ac0-cd11-4b63-8674-e7d37b8e529b" filters="&quot;assetId&quot;='Pipe15'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="6c83d659-d29f-43af-bf84-65ab5001f90c" filters="&quot;assetId&quot;='Pipe15'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe16" diameter="DN200" innerDiameter="0.2101" length="58.89" id="Pipe16" related="Pipe16_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
          <point xsi:type="esdl:Point" lat="51.99978431894982" lon="4.3704450130462655"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="76bcf268-12b4-44eb-b3bb-18d88a387b88" name="In" connectedTo="d229adee-94ea-44b5-be71-65f27a846d8c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="fd52d394-5e5c-4ec7-997b-892cbaac7b2f" name="Out" connectedTo="635c064c-ab4e-4b27-8ef1-25203f3e695a" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="fb6ec3c9-5db9-406c-9bc3-93586bcdbef4" filters="&quot;assetId&quot;='Pipe16'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="07cede53-331e-4214-92d8-170606b547a3" filters="&quot;assetId&quot;='Pipe16'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="3ba1e5f2-f0cb-446a-b7e0-badad5a77f61" filters="&quot;assetId&quot;='Pipe16'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_9525" id="9525c017-37ee-4d22-a7ee-eb0d8cc14e4e">
        <geometry xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
        <port xsi:type="esdl:InPort" id="95736af2-bcb8-4d69-bd2a-02e162fa08bc" name="In" connectedTo="3aae0210-fb29-4622-a6b6-a0a547e8e064" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="d229adee-94ea-44b5-be71-65f27a846d8c" name="Out" connectedTo="76bcf268-12b4-44eb-b3bb-18d88a387b88 dbe6a482-6fbe-4f2a-81ef-764d77436da9" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      </asset>
      <asset xsi:type="esdl:HeatStorage" name="HeatStorage_9ba8" capacity="67031648190.61025" volume="538.4587124109171" id="9ba847b8-4aba-4872-a0af-f7147e469028">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.371501803398133" lat="51.999520103655605"/>
        <costInformation xsi:type="esdl:CostInformation" id="89b89713-2faa-4da1-b96a-18a1b5bb89e5">
          <installationCosts xsi:type="esdl:SingleValue" value="10000.0" id="f39d9dcb-f6f5-40ed-b11a-704cf6df44a4">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" unit="EURO" physicalQuantity="COST" description="Cost in EUR" id="7ab6bc15-5a9e-4c60-a2c7-7398c0c4838f"/>
          </installationCosts>
          <investmentCosts xsi:type="esdl:SingleValue" value="800.0" id="fb169372-5692-4b92-9968-98bdaecaaef4">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Cost in EUR/m3" unit="EURO" physicalQuantity="COST" perUnit="CUBIC_METRE" id="c8edab92-c2f8-4928-86d6-7ca6cd51fd5b"/>
          </investmentCosts>
        </costInformation>
        <port xsi:type="esdl:InPort" id="102314e3-1a27-4f25-b56e-4abb25d12924" name="In" connectedTo="dd25ed58-8b3d-4d88-9d80-78af83ac7de0" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="4476a51d-21af-4c26-8d1e-123e614374c3" name="Out" connectedTo="ece8cf82-6138-4c9d-9333-27adff82d323" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="7d393a06-7ef9-4297-b9c4-66209b487038" filters="&quot;assetId&quot;='9ba847b8-4aba-4872-a0af-f7147e469028'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="9783cae5-678e-4f36-bf36-7cfe4b1782a9" filters="&quot;assetId&quot;='9ba847b8-4aba-4872-a0af-f7147e469028'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe17" diameter="DN200" innerDiameter="0.2101" length="60.9" id="Pipe17" related="Pipe17_ret">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lat="51.99927900583886" lon="4.370702505111695"/>
          <point xsi:type="esdl:Point" lat="51.999520103655605" lon="4.371501803398133"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="dbe6a482-6fbe-4f2a-81ef-764d77436da9" name="In" connectedTo="d229adee-94ea-44b5-be71-65f27a846d8c" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
        <port xsi:type="esdl:OutPort" id="dd25ed58-8b3d-4d88-9d80-78af83ac7de0" name="Out" connectedTo="102314e3-1a27-4f25-b56e-4abb25d12924" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="1979d021-4440-44ef-bde6-5cf51b4aeffb" filters="&quot;assetId&quot;='Pipe17'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="37ff07ec-3de7-409d-a866-58e03c577052" filters="&quot;assetId&quot;='Pipe17'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772" startDate="2018-12-31T23:00:00.000000+0000" id="5130f9b5-059f-4a86-9fd8-57f463c4f0a2" filters="&quot;assetId&quot;='Pipe17'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_6a29_ret" id="4c15c833-ab9a-446c-bd61-a5a5f602d658">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.3548106114555685" lat="51.994695415007946"/>
        <port xsi:type="esdl:InPort" id="656a82a1-ec90-44b7-bd08-5f92a24c40bc" name="ret_port" connectedTo="a6db9077-26e9-4bac-b2b3-c71fe6a82acd 01728084-0f19-4a22-b29f-de9364a26c52" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="2754d690-fa98-498e-b209-247bb4e0a582" name="ret_port" connectedTo="2548275d-483f-4766-85b4-d22c2a9f6df9" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_dff9_ret" id="245546d9-c0fe-46eb-a27b-94583147676f">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.355959726802834" lat="51.99281923562559"/>
        <port xsi:type="esdl:InPort" id="8985d7ea-4714-441f-b299-f36c1c639544" name="ret_port" connectedTo="ae61e567-96af-49f0-90ed-ff1bfd453627 cf5b12c8-2cf9-4334-a8d5-fa043abb7daf" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="4b223723-96d4-4209-8525-4696f43d582b" name="ret_port" connectedTo="0051bc22-116a-4e68-b2b2-b62011151834" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_0602_ret" id="88f5434c-a4d9-4273-871f-60d47646b0af">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.350150066040208" lat="51.99492002276327"/>
        <port xsi:type="esdl:InPort" id="96891ebd-882a-47fd-af19-a81cdb122692" name="ret_port" connectedTo="61e4ded1-bc9c-4704-bb20-b16af2a3c67b 0c0671cb-2ef8-4852-aa3c-5285149ebbf1" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="d536e651-3635-4e42-a55b-f19b39ed3418" name="ret_port" connectedTo="4469686c-af6f-40ca-b6d5-4499250af092" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_35aa_ret" id="8a330b93-3925-4a93-9991-85783d17f2c5">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.358033875102766" lat="51.98942341528986"/>
        <port xsi:type="esdl:InPort" id="7bb19011-cfe6-477d-9203-03c235b1e19d" name="ret_port" connectedTo="6de3460c-6b8c-4a33-bf42-abf55011618a" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="c1088cdd-865a-4d7e-9c5e-ce061f33c419" name="ret_port" connectedTo="e59acb3d-814f-4edb-b882-4007570a223a 02e20237-3250-4871-ad75-1c1f3312b0c9" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_b463_ret" id="09a0fa54-75b9-4fc5-a9ec-7c73e1d9ac11">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.368405699422867" lat="51.998285701083724"/>
        <port xsi:type="esdl:InPort" id="5331b49c-32a3-4a38-81a1-8360677a1acd" name="ret_port" connectedTo="dcbb9062-2ede-4b26-a379-0fca17a7b2d8 7431f38a-e640-4d94-8655-58323e8e4353" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="1dc3d057-d404-42eb-a953-8377cbf863e1" name="ret_port" connectedTo="ca23fd48-fc5b-4906-817c-2b75f015dbd4" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_c2e0_ret" id="faf16736-c9e0-4fdb-bc09-fdb1b7678092">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.367924309381006" lat="51.99916274034906"/>
        <port xsi:type="esdl:InPort" id="0370c546-4fe2-46f1-9ddc-f356f0c17edb" name="ret_port" connectedTo="4ce40fc2-b560-4082-b991-dd7b5a8daac5" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="0181fb43-c8f6-4999-8074-d7c4dcda4cb7" name="ret_port" connectedTo="cb9ae792-0306-4704-b037-e969b3bb72ba" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_e393_ret" id="e6465f00-cb5d-4b5e-a859-4945666a3bb9">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.370258747042667" lat="51.99876790708756"/>
        <port xsi:type="esdl:InPort" id="2670919c-0194-40a0-8530-558c57be7736" name="ret_port" connectedTo="ed1b5b33-b544-404d-b828-191224faa765 3d414ce7-1aaf-406f-86e5-c271b7e42bb5" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="e088d67f-de67-49ca-bdb1-b8539936e7fa" name="ret_port" connectedTo="29f9e8b7-0268-448e-bc1f-ccf8ddf0e94f" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Joint" name="Joint_9525_ret" id="85f13564-6359-4980-9099-ab1c94ec08f3">
        <geometry xsi:type="esdl:Point" CRS="WGS84" lon="4.369918301211342" lat="51.999369005928855"/>
        <port xsi:type="esdl:InPort" id="29bc94dc-03ba-4a7d-8393-d1d6b3686c54" name="ret_port" connectedTo="e401b6b4-4db0-4b2d-823c-7654553898aa 59cc7042-db6e-40ec-ba44-feacbb294fc1" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="8bfcceab-3397-42d9-96c4-8b1737a4167b" name="ret_port" connectedTo="16d39965-580c-4960-ae4f-01587f7f5bd6" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.56" name="Pipe1_ret" diameter="DN400" innerDiameter="0.3938" length="63.9" id="Pipe1_ret" related="Pipe1">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0063">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="74d84321-1767-4cec-b6e7-b90c06020400"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0711">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="95012cd9-7648-4df5-8c83-74dc73bc16ba"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0057">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="1392ee3f-34f6-4c8e-ab0e-635b9d7ec9be"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.350150066040208" lat="51.99492002276327"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.349234857906909" lat="51.99480606749879"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="4469686c-af6f-40ca-b6d5-4499250af092" name="In_ret" connectedTo="d536e651-3635-4e42-a55b-f19b39ed3418" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="6c8351f3-e1fc-492c-bb40-ebd9590ea84c" name="Out_ret" connectedTo="3bef437b-1f74-4920-be2c-14d60e9d5e79" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="acca29ea-7fc4-45bb-bc24-ff8bc5232d18" filters="&quot;assetId&quot;='Pipe1_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="183b253c-204d-4253-a5ed-4e1401a63f1f" filters="&quot;assetId&quot;='Pipe1_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="b35f1c88-5e52-42f8-b07a-3596cfef4313" filters="&quot;assetId&quot;='Pipe1_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe2_ret" diameter="DN250" innerDiameter="0.263" length="1358.7" id="Pipe2_ret" related="Pipe2">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.335468418848538" lat="51.992967879465304"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.335223001954349" lat="51.993228830790336"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.336467955058524" lat="51.99330810684106"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.339957975709468" lat="51.99392249147507"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.343490284295128" lat="51.99441795681337"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.344077374497806" lat="51.995957167489706"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3450421472109175" lat="51.9957920186638"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.349466099308366" lat="51.996531880655006"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.350150066040208" lat="51.99492002276327"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="04cb1aaa-9142-400a-9dea-2b8fd7a61f86" name="In_ret" connectedTo="2de34c49-31dd-4583-a4f4-3ea83b486fe0" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="61e4ded1-bc9c-4704-bb20-b16af2a3c67b" name="Out_ret" connectedTo="96891ebd-882a-47fd-af19-a81cdb122692" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="384204ae-2c08-4d3d-8696-ae52f065d860" filters="&quot;assetId&quot;='Pipe2_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="63e92936-feb4-4670-b7e3-411d33df40cd" filters="&quot;assetId&quot;='Pipe2_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="b19ea614-350b-4051-9e90-487fd9383db2" filters="&quot;assetId&quot;='Pipe2_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe3_ret" diameter="DN250" innerDiameter="0.263" length="393.93" id="Pipe3_ret" related="Pipe3">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3548106114555685" lat="51.994695415007946"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3546064294682" lat="51.994629353688985"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.353487421528576" lat="51.994525306914014"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.350767918332793" lat="51.994048009879315"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.350572848784311" lat="51.99419169498909"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.35049010343325" lat="51.99427096933502"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.350150066040208" lat="51.99492002276327"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="2548275d-483f-4766-85b4-d22c2a9f6df9" name="In_ret" connectedTo="2754d690-fa98-498e-b209-247bb4e0a582" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="0c0671cb-2ef8-4852-aa3c-5285149ebbf1" name="Out_ret" connectedTo="96891ebd-882a-47fd-af19-a81cdb122692" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="78b86931-a2b8-4283-9415-bcbb718bc483" filters="&quot;assetId&quot;='Pipe3_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="83803df5-8d7e-44af-bbd6-4312e104b898" filters="&quot;assetId&quot;='Pipe3_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="f9e396f2-834f-4756-aecf-1b1dbd7c1b64" filters="&quot;assetId&quot;='Pipe3_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe4_ret" diameter="DN250" innerDiameter="0.263" length="484.9" id="Pipe4_ret" related="Pipe4">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.359204849310848" lat="51.9964608676461"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.358874341118289" lat="51.99634031041962"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.357662636276866" lat="51.99647242791106"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.356760662275853" lat="51.99632049276227"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.357388559599185" lat="51.995296568531046"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3548106114555685" lat="51.994695415007946"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="c77c9877-1d64-4695-a876-5a730f6e0b5e" name="In_ret" connectedTo="2cdce875-65f6-4ce9-b7dd-c6438b24da2e" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="a6db9077-26e9-4bac-b2b3-c71fe6a82acd" name="Out_ret" connectedTo="656a82a1-ec90-44b7-bd08-5f92a24c40bc" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="b81a826e-b775-405e-bd1b-eeeed31c21ef" filters="&quot;assetId&quot;='Pipe4_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="a705f775-1e7b-4501-ab05-312734c06e00" filters="&quot;assetId&quot;='Pipe4_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="9780c774-2a29-45db-8309-3a15ab9a68f1" filters="&quot;assetId&quot;='Pipe4_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.25" name="Pipe5_ret" diameter="DN150" innerDiameter="0.1603" length="223.2" id="Pipe5_ret" related="Pipe5">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.004">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="fa85538e-ebfa-4bce-8386-04980e793e18"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.03725">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="3bafa031-f40f-42fc-b409-e35fffe5f457"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0036">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="893337e3-58f1-4fb4-8c25-68d71b11fb71"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.355959726802834" lat="51.99281923562559"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3548106114555685" lat="51.994695415007946"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="0051bc22-116a-4e68-b2b2-b62011151834" name="In_ret" connectedTo="4b223723-96d4-4209-8525-4696f43d582b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="01728084-0f19-4a22-b29f-de9364a26c52" name="Out_ret" connectedTo="656a82a1-ec90-44b7-bd08-5f92a24c40bc" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="9c33ae55-eb38-4d51-8132-0f684c4ba387" filters="&quot;assetId&quot;='Pipe5_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="393ead64-47f6-4644-a3c1-a76088a139ae" filters="&quot;assetId&quot;='Pipe5_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="707fbdf4-9e94-4c28-a406-eba163fc470f" filters="&quot;assetId&quot;='Pipe5_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe6_ret" diameter="DN250" innerDiameter="0.263" length="1690.3" id="Pipe6_ret" related="Pipe6">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3440007630795785" lat="51.985594550249836"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.343034772645288" lat="51.98552517176381"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.343219902738562" lat="51.986007515204804"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.343698652108816" lat="51.98719683300048"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.343444752901676" lat="51.98784433718859"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.343446359422575" lat="51.99011052812386"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.34421830382353" lat="51.99001142596188"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.345291860920478" lat="51.99013695533001"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.345228584386799" lat="51.99034176564879"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.349083928725807" lat="51.99103547105928"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.348552565812081" lat="51.992000034055465"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.351505614554315" lat="51.99250212711829"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.35188916468059" lat="51.991986821004126"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.354455838337416" lat="51.99246248839698"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.355959726802834" lat="51.99281923562559"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="54b62f6a-3615-4acb-9216-6132f84fd111" name="In_ret" connectedTo="2554a536-e0fc-47ba-af67-94be7eaeb643" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="ae61e567-96af-49f0-90ed-ff1bfd453627" name="Out_ret" connectedTo="8985d7ea-4714-441f-b299-f36c1c639544" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="1d72d9eb-0f56-4f4f-93cc-56081f47dbbf" filters="&quot;assetId&quot;='Pipe6_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="76bea557-7af5-435c-9d1e-1b0d2229489d" filters="&quot;assetId&quot;='Pipe6_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="33eb0b98-baab-4aee-a601-edb43820b619" filters="&quot;assetId&quot;='Pipe6_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe7_ret" diameter="DN200" innerDiameter="0.2101" length="403.93" id="Pipe7_ret" related="Pipe7">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.358033875102766" lat="51.98942341528986"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.357225150280455" lat="51.990665496177705"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.35612974289599" lat="51.99250212711829"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.355959726802834" lat="51.99281923562559"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="e59acb3d-814f-4edb-b882-4007570a223a" name="In_ret" connectedTo="c1088cdd-865a-4d7e-9c5e-ce061f33c419" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="cf5b12c8-2cf9-4334-a8d5-fa043abb7daf" name="Out_ret" connectedTo="8985d7ea-4714-441f-b299-f36c1c639544" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="c184eaa9-c3e5-4a82-8f10-56730cb6e2ca" filters="&quot;assetId&quot;='Pipe7_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="ad204796-45fd-46a5-93dd-2c82eee6a9d0" filters="&quot;assetId&quot;='Pipe7_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="c95a1095-66a3-4039-8c11-598671197773" filters="&quot;assetId&quot;='Pipe7_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe8_ret" diameter="DN200" innerDiameter="0.2101" length="104.18" id="Pipe8_ret" related="Pipe8">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3588733626863565" lat="51.9889212877054"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.358438304656425" lat="51.98882218291161"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.358033875102766" lat="51.98942341528986"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="288536a9-3fcf-4511-a182-68ad85d8ae20" name="In_ret" connectedTo="f0fbe6cf-7439-4a57-9137-c4452e3c7dda" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="6de3460c-6b8c-4a33-bf42-abf55011618a" name="Out_ret" connectedTo="7bb19011-cfe6-477d-9203-03c235b1e19d" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="90347af1-ab70-408e-9dc6-48a38092bd47" filters="&quot;assetId&quot;='Pipe8_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="8f855dc7-9754-4f83-b8d0-119db093ef8f" filters="&quot;assetId&quot;='Pipe8_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="05befcb3-986a-4216-b801-4c9f6915dbd4" filters="&quot;assetId&quot;='Pipe8_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe9_ret" diameter="DN200" innerDiameter="0.2101" length="53.2" id="Pipe9_ret" related="Pipe9">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.367928468290946" lat="51.99916480455774"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.367938710740932" lat="51.999168262107005"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.368502661385395" lat="51.9994879036446"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="cb9ae792-0306-4704-b037-e969b3bb72ba" name="In_ret" connectedTo="0181fb43-c8f6-4999-8074-d7c4dcda4cb7" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="5c540dec-c511-4d9f-8788-ae0d9caf5bfa" name="Out_ret" connectedTo="8b9b3b28-f224-4642-8b37-f84fcf540c2e" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="47936a77-29c5-4bd0-a5ab-b7b7ff88f5dd" filters="&quot;assetId&quot;='Pipe9_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="ac3ff034-cade-4a4a-9477-ccc57d2f4023" filters="&quot;assetId&quot;='Pipe9_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="ae487853-d004-4e35-9b00-baf41374335a" filters="&quot;assetId&quot;='Pipe9_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe11_ret" diameter="DN200" innerDiameter="0.2101" length="102.7" id="Pipe11_ret" related="Pipe11">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.368405699422867" lat="51.998285701083724"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3679277752889245" lat="51.999160108482904"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="ca23fd48-fc5b-4906-817c-2b75f015dbd4" name="In_ret" connectedTo="1dc3d057-d404-42eb-a953-8377cbf863e1" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="4ce40fc2-b560-4082-b991-dd7b5a8daac5" name="Out_ret" connectedTo="0370c546-4fe2-46f1-9ddc-f356f0c17edb" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="d45fdb6c-4a03-4908-a185-8a07024974f8" filters="&quot;assetId&quot;='Pipe11_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="120ade12-d9c6-4a45-b239-d56a588468b9" filters="&quot;assetId&quot;='Pipe11_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="96f3c870-162c-4302-a2ab-5eb725d1d87f" filters="&quot;assetId&quot;='Pipe11_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.4" name="Pipe12_ret" diameter="DN250" innerDiameter="0.263" length="1695.06" id="Pipe12_ret" related="Pipe12">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.005">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="faac539b-4b7c-43f8-abcd-f08fa2652b7b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0587">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="d23b4eeb-a419-4c16-bc7e-280a76116f04"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0048">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="a2b91e8d-471d-4276-a8f6-4efb01054b4e"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.358033875102766" lat="51.98942341528986"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.358335460597678" lat="51.9896414426195"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.363308048432978" lat="51.990599428912915"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3656512071836415" lat="51.99140544288403"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.367015611554548" lat="51.99175559197406"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.369055647987936" lat="51.99205288622196"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.371890986540468" lat="51.992614436638156"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.369453529130539" lat="51.9964526103122"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.369134268411443" lat="51.99698107661307"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.368405699422867" lat="51.998285701083724"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="02e20237-3250-4871-ad75-1c1f3312b0c9" name="In_ret" connectedTo="c1088cdd-865a-4d7e-9c5e-ce061f33c419" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="dcbb9062-2ede-4b26-a379-0fca17a7b2d8" name="Out_ret" connectedTo="5331b49c-32a3-4a38-81a1-8360677a1acd" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="6e4f13db-4dc8-4a80-858c-4c15dc4e77de" filters="&quot;assetId&quot;='Pipe12_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="4ea512eb-d201-4067-ba46-d59d249d524c" filters="&quot;assetId&quot;='Pipe12_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="37596dcc-327b-45aa-9fa6-a7fab5dcd6ab" filters="&quot;assetId&quot;='Pipe12_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe13_ret" diameter="DN200" innerDiameter="0.2101" length="137.58" id="Pipe13_ret" related="Pipe13">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.370258747042667" lat="51.99876790708756"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.368405699422867" lat="51.998285701083724"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="29f9e8b7-0268-448e-bc1f-ccf8ddf0e94f" name="In_ret" connectedTo="e088d67f-de67-49ca-bdb1-b8539936e7fa" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="7431f38a-e640-4d94-8655-58323e8e4353" name="Out_ret" connectedTo="5331b49c-32a3-4a38-81a1-8360677a1acd" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="b5700fb4-61ca-4a52-bae9-626a4833d2f4" filters="&quot;assetId&quot;='Pipe13_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="f6b62d8a-1a79-4da0-a263-ca66d1d7d0dc" filters="&quot;assetId&quot;='Pipe13_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="cbae98b2-47e3-4e9b-8920-d87aa30073b4" filters="&quot;assetId&quot;='Pipe13_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe14_ret" diameter="DN200" innerDiameter="0.2101" length="148.28" id="Pipe14_ret" related="Pipe14">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.3721244417482765" lat="51.99937396000665"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.371998986068785" lat="51.99922038334009"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.370258747042667" lat="51.99876790708756"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="df4e1451-e90d-41ef-ba45-cbc35016fc45" name="In_ret" connectedTo="6a4e4835-ddee-4652-9cfa-2c8d49821d6f" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="ed1b5b33-b544-404d-b828-191224faa765" name="Out_ret" connectedTo="2670919c-0194-40a0-8530-558c57be7736" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="77a8947a-411a-4054-bb67-330132d4ccd5" filters="&quot;assetId&quot;='Pipe14_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="7546cfcf-76ef-44e4-938e-07f875bcfdbf" filters="&quot;assetId&quot;='Pipe14_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="1d6475e2-e63d-410a-a54a-cf94afd92fbb" filters="&quot;assetId&quot;='Pipe14_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.45" name="Pipe15_ret" diameter="DN300" innerDiameter="0.3127" length="70.85" id="Pipe15_ret" related="Pipe15">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0056">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="f4cee538-cc3b-4809-bd66-979f2ce9649b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.05785">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="e4c0350c-cd79-45b4-a45c-6259c750b478"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0052">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="9a97f588-10fe-4a34-b0f2-277862151763"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.369918301211342" lat="51.999369005928855"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.370258747042667" lat="51.99876790708756"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="16d39965-580c-4960-ae4f-01587f7f5bd6" name="In_ret" connectedTo="8bfcceab-3397-42d9-96c4-8b1737a4167b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="3d414ce7-1aaf-406f-86e5-c271b7e42bb5" name="Out_ret" connectedTo="2670919c-0194-40a0-8530-558c57be7736" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="00bd42bf-9ad0-47f3-89cc-9dd7adce9162" filters="&quot;assetId&quot;='Pipe15_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="c928aee2-1eb5-412d-8a95-a3d9dca6e6ca" filters="&quot;assetId&quot;='Pipe15_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="f8114971-dee7-4a82-a08d-73e3833423af" filters="&quot;assetId&quot;='Pipe15_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe16_ret" diameter="DN200" innerDiameter="0.2101" length="58.89" id="Pipe16_ret" related="Pipe16">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.36966321118856" lat="51.99987431903982"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.369918301211342" lat="51.999369005928855"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="0ca59c9d-ad1b-424d-885a-a5ef8657356a" name="In_ret" connectedTo="9d9483df-56a8-4573-9b7b-dd010f2d4c6b" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="e401b6b4-4db0-4b2d-823c-7654553898aa" name="Out_ret" connectedTo="29bc94dc-03ba-4a7d-8393-d1d6b3686c54" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="b5733d7e-158b-49b6-9c32-5cf5a7214817" filters="&quot;assetId&quot;='Pipe16_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="9aca481f-2bd3-4d39-8345-30545430cd2b" filters="&quot;assetId&quot;='Pipe16_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="2cd15ad1-33bb-4c36-82f0-f5dee8382e70" filters="&quot;assetId&quot;='Pipe16_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" outerDiameter="0.315" name="Pipe17_ret" diameter="DN200" innerDiameter="0.2101" length="60.9" id="Pipe17_ret" related="Pipe17">
        <material xsi:type="esdl:CompoundMatter" compoundType="LAYERED">
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0045">
            <matter xsi:type="esdl:Material" thermalConductivity="52.15" name="steel" id="930aa5cf-b76e-4049-afa7-ea79445faf55"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.04385">
            <matter xsi:type="esdl:Material" thermalConductivity="0.027" name="PUR" id="f6bd7242-b1a3-4b24-9edd-ad58a830444b"/>
          </component>
          <component xsi:type="esdl:CompoundMatterComponent" layerWidth="0.0041">
            <matter xsi:type="esdl:Material" thermalConductivity="0.4" name="HDPE" id="81df81a9-ac8b-4c9d-8d71-dd2bbee92fa3"/>
          </component>
        </material>
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.370718747437219" lat="51.9996101037456"/>
          <point xsi:type="esdl:Point" CRS="WGS84" lon="4.369918301211342" lat="51.999369005928855"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="ece8cf82-6138-4c9d-9333-27adff82d323" name="In_ret" connectedTo="4476a51d-21af-4c26-8d1e-123e614374c3" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
        <port xsi:type="esdl:OutPort" id="59cc7042-db6e-40ec-ba44-feacbb294fc1" name="Out_ret" connectedTo="29bc94dc-03ba-4a7d-8393-d1d6b3686c54" carrier="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret">
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="HeatIn.Q" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="c71dbb1d-2f49-4f88-8396-bf06de244558" filters="&quot;assetId&quot;='Pipe17_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="FLOW" unit="CUBIC_METRE"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="Heat_flow" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="b01b22d3-f542-46f0-9759-232967dca028" filters="&quot;assetId&quot;='Pipe17_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT"/>
          </profile>
          <profile xsi:type="esdl:InfluxDBProfile" port="8096" endDate="2019-12-31T23:00:00.000000+0000" field="PostProc.Velocity" database="42980a3a-7e0f-4ee8-ac05-f16ece4246ed" measurement="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret" startDate="2018-12-31T23:00:00.000000+0000" id="5a7e5d84-061e-46d8-8059-8e616caafc80" filters="&quot;assetId&quot;='Pipe17_ret'" host="omotes_influxdb">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" perTimeUnit="SECOND" physicalQuantity="SPEED" unit="METRE"/>
          </profile>
        </port>
      </asset>
    </area>
  </instance>
  <energySystemInformation xsi:type="esdl:EnergySystemInformation" id="9d77d097-2ad4-4028-8b65-a3f136507a07">
    <quantityAndUnits xsi:type="esdl:QuantityAndUnits" id="25075c4d-b03e-4395-8e2b-20dc3d31282e">
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Power in MW" unit="WATT" physicalQuantity="POWER" multiplier="MEGA" id="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" description="Energy in kWh" unit="WATTHOUR" physicalQuantity="ENERGY" multiplier="KILO" id="12c481c0-f81e-49b6-9767-90457684d24a"/>
    </quantityAndUnits>
    <carriers xsi:type="esdl:Carriers" id="82fb7d85-2f43-484a-8730-0c65ea567781">
      <carrier xsi:type="esdl:HeatCommodity" supplyTemperature="80.0" name="Supply" id="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772"/>
      <carrier xsi:type="esdl:HeatCommodity" returnTemperature="50.0" name="Supply_ret" id="58d6d5fc-8a6a-4a4d-9a9e-5992e18fe772_ret"/>
    </carriers>
  </energySystemInformation>
</esdl:EnergySystem>
