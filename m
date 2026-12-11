Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A8E606A339
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 22:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Kf8n7Abi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3880681E73;
	Fri, 11 Dec 2026 22:46:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xZfRa4Q-YMSi; Fri, 11 Dec 2026 22:46:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A1F7881E58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797029178;
	b=gw8boY27K1JrhLe49jOrVsfZa23pGNpfjzaiuQQmL6Khe3VvlLpKn/b/+ln1EEZixBQu
	 Y2vZrTMxs4szYNarrfC6XhrK9VsEsIevqvCYyl4QeV/NLfb0SmTP6fyuDKkKkTjEUp1IE
	 DLnRg9cv1Zy0L08sc+V1EQx/kWthfLdaOZaOXyPIgXu9PaRRJMo3l3AQcHTwpwapP5IVH
	 YRnKZezeP/aR1LU7UgT9DEcXdOYWpC4q6u5mK+kVYEUVJDGUT6d5kP/Bir32djKNpml9T
	 /TtHJZSkBY6tW1qHOm0AFOXEpG3rld0Mrqpp6Eu+gO30EH+AUmcxjnVy6T8Ipx9t6bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797029178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:
	 Subject:Date:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZIhfZwqsF2HWG3zS0NOglogxE9l1DxEjiR2lZXB92hU=;
	b=BiGPA2+aqcxHa6rRGuSjPrn73ezc9Oe9wPI8+FUgq62q364cUZn1RhATNtkpCVMRd4bj
	 scG3utaqYcKMbrVQHEDDCJ9hReERMGeIIPZd6w7PQgvAN8BpGbGmAcng0UsKKPoIKpAi5
	 8+FJ0uTISZN926mery1Cu9IgUyAqKNoLYyEduCOz9gQJ0Yp0UKmYN/5eppHcn8mfHOcTX
	 3lWxWJl1y9F9iicDYekxbN6cMWfAV2HNpA1pyd+BkMTXkDZnyUGk39xmpnzc8E2YHnXfh
	 ZvF4MNqHpKmTV7hVmXHQBX/t0UxQiGvupnvn7QolLAnhavtLsRoFLv2knaOWKnSzNlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797029178;
	bh=ZIhfZwqsF2HWG3zS0NOglogxE9l1DxEjiR2lZXB92hU=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Kf8n7AbiTLDLZhNlOPxh75fC7qMV4xck01zpyrpSdzYQm4bMZTkPDf1BPVttibjWn
	 6rfJk8/N1lQCrXFW/ysjkSCEFR49SzV0urbvJlWBx9ehHgdOl4xG43ym2XUmo8vDxq
	 TFjlvY5rPsDJL3H5fnSBpRXlDezn4YfqxE5Wzu8AoCx5yHd8pPNnxtTibjL+ewCn4r
	 t/EzPyZ2JQo31mX1OhgklIbgWltw2p7TObTQ6bcVKEdSIIAuOJBvpiSEZ7PTOQku7P
	 rwJfFTnuSrFt//h29unExMGaM7tOxX7EWZUvyv7+Uz/SaOMd+4UkN2BACq4L1yeh41
	 MF2KxvoAChFrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A1F7881E58;
	Fri, 11 Dec 2026 22:46:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7B15F3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9DE9440C30
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WGflKWijazUp for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 22:46:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3561540BEC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3561540BEC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:14 +0000 (UTC)
X-MC-Rep: binary re single
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11020118.outbound.protection.outlook.com
 [52.101.84.118]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-79-xvdyplfqNseDJMWnPp-yPA-2; Fri, 11 Dec 2026 22:46:10 +0000
X-MC-Unique: xvdyplfqNseDJMWnPp-yPA-2
X-Mimecast-MFC-AGG-ID: xvdyplfqNseDJMWnPp-yPA_1797029170
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by AMBPR01MB890819.eurprd01.prod.exchangelabs.com
 with HTTP via P2P; Fri, 11 Dec 2026 22:46:08 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Fri, 11 Dec 2026 22:46:08 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Subject: [PATCH v2 0/3] usb: ci_udc: fix a crash on a mass storage reset
Date: Fri, 11 Dec 2026 23:45:48 +0100
Message-Id: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WOyw6CMBBFf6WZtWNKa0BY+R+GRR+D1ADVPoiG8
 O8GjGuXNzk55y4QKTiK0LAFAs0uOj9Bw8SBgenVdCN0FhoGgouyEFygjglH5SY0DrM1aOmZKRN
 2Q449VlyXqlakpDRwYPAI1LnX7r+23x2zvpNJm3QjeheTD+/9wFxs3K8l/7TmAjlWWoqq1lydu
 vPFqqRw9DYPR+NHaNd1/QDmLIr14QAAAA==
X-Change-ID: 20261202-bst-main-ci-udc-dequeue-flush-70b6a9aea33c
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <bstruempfel@data-modul.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: FR3P281CA0199.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a5::16) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|AMBPR01MB890819:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6e81dc15-2105-4e7e-aef7-ccf4beec304e
request-id: 54ee2607-74bb-4b63-1c33-08df57d88c19
X-MS-Office365-Filtering-Correlation-Id: 54ee2607-74bb-4b63-1c33-08df57d88c19
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|7416014|10070799003|23010399003|55112099003|261028144727099003|261021123027099003|56012099006|261022075727099003|261102123227099003|261022105027099003|261009223027099003|10067099003|261021121427099003|261026140227099003|18002099003
X-Microsoft-Antispam-Message-Info: kvgrN+N6NqpBcR0WVlCAOsFfeY57LGIuhlXFCozQ0V3UTLSC4cAjFeGIka2cTleZmwRqPaUJcbH8kOBDRH+oEnjRAPUzP5z81Do8PIbI83nss1cDwWF3DDQsAw4Kv+FzH+eu5t1jJE2MSqRbUbN/iMqsByI3EZRs4r9PyP23vWuiNTJenXUGju/dmVaGJcY+eb/pv0evKBJa+Uyf0O20WCPVSTj3nbjdH5djHdBm8MC+DGRP2LYQotWHNgxMe5opW1Ctult7G3tQzxYVjF9Iktlmw/jydW7h08RUSCFvKGuQTL3Im7/WfdpTQBU6saUjbOlnHGrjmgjzeMbXB6878xeoaADySa95iKkva33ix2ylaDpU9VxSpqxSE9KcRAot2Fn+AxTeppR6UN65TZmWkKlk9+RRxZrCSEppBDBO2pd9NDGyPYs0UHCaQLmOs5fL2qNop67LItW25PAthvckynAjPE+/KB+kii8vv4ve0pM2Pqk+0goqbKUAi5Y+tMrBYfZLr+trbTShINmhT6DJLnuEQTdnBUB0UkpHyFYpQga1QLziY8RALc1A4dhZ+/kaBUVGBDrSruzrJDcoQupr4gSvuHjJdQHL31DijKjTA9Wk/S91CkTQ1Red+vrxW8l7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7416014)(10070799003)(23010399003)(55112099003)(261028144727099003)(261021123027099003)(56012099006)(261022075727099003)(261102123227099003)(261022105027099003)(261009223027099003)(10067099003)(261021121427099003)(261026140227099003)(18002099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cG81eWRTMUJMUEg2Y01pL3dmdzJEaUZQTHp5R0tVVEVySUoreFVVU0ZLM3oz?=
 =?utf-8?B?Z0dzZC9FdHh6aTl1WFpzVlY1VWpwODBOc2hsK3NyNTdmdTFnNDBSMXVoeDc1?=
 =?utf-8?B?MUFZL0p6R2tHRkhUR3JIZjFXVUtzWStHMUhlbHpFK0lKcThHNWh6K1BhMnA2?=
 =?utf-8?B?S2loTXZObFlvN3FkL2FEbEREWXRsWnhYTHpqLzdXeUhPemtnbm52cnE4SDdi?=
 =?utf-8?B?ZEdGbFRZSm9UelZPOThyRFhnMTRVSitwRHJKQk9hOXVIcnYrNXMrMGFiQVNG?=
 =?utf-8?B?VlEwbDd5WlZDZHc2ZnVRc1N0bGFxSGl1L1F1NDluc28vWWlQVzl2R2FiZHI4?=
 =?utf-8?B?RWNySWk0UGtlOU9waisyeVArdU5hODlKNEc5dkNNSmpvY0VFVGVpTkxJVEc0?=
 =?utf-8?B?dHJteXdHUTkrWWg0akZjYit2TGt2dGkzdktzNGQzMHR4d3hQQjMwNnVwajRN?=
 =?utf-8?B?VncwUWlDMjZ6QTJ6TDdzOHJpR216cDNyL3IwVFFhdURHZW4yQThUUWx3ZzlJ?=
 =?utf-8?B?UlhCT3lGTGk1YmFKV1ZmUXMyaWt3OEZMdVhCS2xhcXBXdTVhVUlLV1hKeUZE?=
 =?utf-8?B?cFpubkZBeXYrM0lvdWhBdWZMRU9Jd3lTUi9KdktrYmxKZzVWR0dodVl2V0lV?=
 =?utf-8?B?ME1hTllSeXVRMysvZ2RXME9TMndLYXhkVDQrTmJ2OGIxZEU5M0ZDbXIrZlUx?=
 =?utf-8?B?WndBV2dDenJRbnJZbFFyVCtMdjNwYjJaa0NwVWFmQ1d6OVNRZWZhQXdsUFU0?=
 =?utf-8?B?Y3pPbkpRdnZwWE82QUNQSGZpZUhvREhlRVorS1YwbDVsS1dHdXpvZTNTc3dY?=
 =?utf-8?B?cDdpUTcxb1NLem56cTR4NXFDYmV2dnNRMjFmNEhPL2o0Z2JRa2w4UG8xUldv?=
 =?utf-8?B?SDl4YlBrelhMV3gyRFRKVUJ1SUR4UWdzSXhtUkhZTHZld25HaFJLVUhWMEVY?=
 =?utf-8?B?TU5aOXdzT2xTYnJJNmpPMXpwMnIyNWdxYm5IQWw2aG41c3lNbUhVcFlLZmZG?=
 =?utf-8?B?U3Z1OTc3ZkRybDVSSEo3UDg0U0NIMHg4MkpHZURMRWtNTTNWV244R2lIVGhY?=
 =?utf-8?B?OHkzNmxrRXdGeUlneGtDUnlLcFVGMW82eUNRTmI3aSsvQTgwQ1grelJ0dThG?=
 =?utf-8?B?SldtcUxEQlFuNEVKS2R1Q3EwdTBURkV5VEhiclZnTE5hOWc5R0NBMkZCd0w0?=
 =?utf-8?B?c1MxdHhIK0o0RmhTUkV4QTlscEVSVjZXYWErRFUxT3BPZzlFOXFvY05BM2Rm?=
 =?utf-8?B?YkZ3NzhvNHJzN3piWGR4KzErVnlTRXROdEk3RTZPMDdKaDhUQUQ1TmNQOTV2?=
 =?utf-8?B?Z1lSWDR5bjV0Q0hkUWN6NUtPVlcwdnhEUHZaSXZWVWt4U0ZNSk02c1ZrUVVq?=
 =?utf-8?B?RzB2aXVyUlBwekQ5b0JDbUpyc1BXK1NndWYwMldRVCsvSTdKMXI4TlNnT3pq?=
 =?utf-8?B?WDVVcCtmKzIyZm9tR3dOZWJManQxOTdWYXBYeFFqYmI3RldVZnQ5YnFHUDJQ?=
 =?utf-8?B?QUM2YTl0SFJqbXRxODF4Y3dkcjM4aURSZHQ2bVgzbTd1NTd1bFM3ZHZQRDdz?=
 =?utf-8?B?dllMeVdnVFIwTFQvU3ozc1ZPV0xpWlVtTHYzWWh5RnduTVRWYkRTUFpQWDJL?=
 =?utf-8?B?WjY3M0JLb1Bpd1YyU25mNGlCVjNuazlqQUpxL2NOZXhYbHRxcjcvQzhweTl5?=
 =?utf-8?B?ZVhyWEs2U3pkZ3hZVDRYZk1PUEJuMy9GZG5ISEM3NlhZdUZ0WnNNZkNkL1FZ?=
 =?utf-8?B?YmtSZjE5TDNJcHh0bE4vNk0yY0FaMEVsa2l0T2tWVlBMZk5DRFlpUEVZbnlY?=
 =?utf-8?B?S3lOZzVMeml0TGE2T0QvT21lSFdFdUlaQmt0UEdpaHUwRnZQTG9vcnF5OTYx?=
 =?utf-8?B?eTczcFpOSld4bTREeUlNdERwVWl0WkRIb0x2dVlvNlh5cWZJcHVDWE55VTZp?=
 =?utf-8?B?dVZEd1oxUlVnL3RWaGY2U09iSGcycWZSd25JRHFrQThoZkRYUmNUQTM2RGk1?=
 =?utf-8?B?SWVsaFJINGNlVDRORDhIeVJlU1FVaTU1dENVajgwMEh2YXhUc2twaExTUzla?=
 =?utf-8?B?Szk4V1BFTnZ0dUJNZTlYTlExYi9EcmNPaHBrelZQNnpxcTh4WXhZTk83aWl4?=
 =?utf-8?B?L2JudXlGUjc1VzBqZVNVYTAzZUxKNXBZU05seEdrdGh2TlpCQXZCRjJiYURx?=
 =?utf-8?B?Sm9FODQ2SVM4T3FHVVJEdjZtUEErOWNhanJEYzJ3ZmZBSGUzQ2Z5VDBPUUx1?=
 =?utf-8?B?ZS8weFV5bHg1RVlkMEozcmtJYW43Q1RSbDJoTVpWNUhwaS9sbnU4U3kzS2NC?=
 =?utf-8?B?a256L0kvL2xsUWIzcDhyRng1MDVLMldPNjI4Ym5LSWxFWnNPQzhGczRyTHJL?=
 =?utf-8?Q?5zdJ7AWVtY9yd2X/g2QUPKsUC7jA4dCP2h7aQshZbzSjx?=
X-MS-Exchange-AntiSpam-MessageData-1: deIlLe+t4YJDyRs9VKIkgpaWwWBqnmjQX7I=
X-Exchange-RoutingPolicyChecked: gNAy6k6KUAEREf54dQJBBAm1JmLZ5AgEoskDxVwz4infZBePS8wkIljZspa3wFSZsBjgTC3XR4ijM5MBsTNEyokq876Q5Qby8Lr8dB1m1MFuQ6iY+9MYOBnmsYM7xAxNZRl0z+xDJLYTw7M9e3G5LdmkcMYsli+bYIuWjdKB2Jis1+uSfLIUKss4MdfbYrByiol07VKnsSvlaVMYeVdS4HnQU4bYLtKzIlbvVbXLxjrXktjpz2IjVA/PgdGLGKHHHcJXn+vlK4G8owbIx0Cb/QMS3vQ7Od6Prqlu781uGNImRTDjzxgA94ix1uKC+gDrmBVaMjxY0IPIFyL5G6ZQow==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54ee2607-74bb-4b63-1c33-08df57d88c19
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:46:08.5536 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0O+W+vH3S0aqdtjgzgq7FWLsUJKeXhg1SL0oLFqcToRoEYodN/zFGqjr0QS11GqqFEb5s34rj7kmSi+LEk413f0/3Qk9Qkfmh6iq7hCdWsA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR01MB890819
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3m1VfuBQiirWUxw238GDOOY0R5Xeu_IjPqEsN8qcuow_1797029170
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Bulk-Only Mass Storage Reset during a ums transfer crashes U-Boot on
ChipIdea controllers: f_mass_storage dequeues a request the controller
still works on, and its late completion hits an empty queue. Patch 1
stops the crash, patches 2 and 3 take a dequeued request away from the
controller.

Tested on an i.MX8MM board (imx8mm_data_modul_edm_sbc_defconfig) with
ums and a Linux host, resetting the device during a read:

  dd if=3D/dev/sdX of=3D/dev/null bs=3D1M count=3D200 iflag=3Ddirect &
  sleep 3; sg_reset -d -N /dev/sdX

Before: Synchronous Abort. After: ums keeps running. Getting the device
back on the host after the reset needs further changes in f_mass_storage
and ci_udc, which I will send as a separate series.

---
Changes in v2:
- Switch to printf() for logging, as used in the rest of ci_udc.c
  (suggested by Mattijs)
- Link to v1: https://patch.msgid.link/20261203-bst-main-ci-udc-dequeue-flu=
sh-v1-0-7b3279b0a4f8@data-modul.com

---
Boerge Struempfel (3):
      usb: ci_udc: ignore a completion on an empty queue
      usb: ci_udc: factor the endpoint flush out of ep_disable()
      usb: ci_udc: take a dequeued request away from the controller

 drivers/usb/gadget/ci_udc.c | 62 +++++++++++++++++++++++++++++++++++++----=
----
 1 file changed, 51 insertions(+), 11 deletions(-)
---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261202-bst-main-ci-udc-dequeue-flush-70b6a9aea33c

Best regards,
-- =20
Boerge Struempfel <bstruempfel@data-modul.com>


