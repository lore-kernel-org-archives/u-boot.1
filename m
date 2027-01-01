Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D361606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 02:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l5aDvRkX;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I0VZEC04
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D973D40675;
	Fri,  1 Jan 2027 02:01:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yL5-tmD5RzGh; Fri,  1 Jan 2027 02:01:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C622E40624
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798768911;
	b=h6Lg2Ni4H8wbJG9KnbRHvk4j5X/dXUqd1QYdhozK9daIz6xdkqcG1VLwquq23G6gTIUE
	 oP+94bCnyHZRG6btwo6/w/IVKoRvA9kfaW1DrYCjJ5XfDQpbeHP3hc8PvXqEZo8ZRmEwH
	 IWU0pqUO4BlwlGomZ0qEFLcbMJ6W2BcLJzDNcOLialYyZmZmSUeS2avtTnQX0f6qBBdtK
	 Si4TeuEEszSFLIGVLnL/hwYYtjRVlgzmwPY//ML/W+jhn9//uv7puc9qD36JGfBni/EhN
	 I3oEPeXFwyIdskYuNG7tWQa+csO3m3MOCVLURN2B8xdPKiYi/LR9DpiWRIvv19homog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798768911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TVuFnhvx+XvnNXseGK/iRxAtQBMv/W5En9eDb/JsTBQ=;
	b=mEwi2LIS5vTA9L/ZLf83DXBaePSJeT8CroNz0aXmENYlsnaApWv9+R01hiXJg8IV/m7U
	 njA0OzpuIBU93p4zkVXNTZmVbplbpmoS7RCl/owGq1mv7wWULLIrlGGqx9ZmgJ/9aoi7/
	 PAGGCFXEm5XoMSrwPCJG6Z3GOoP1Al6xrsCG/zYztby4T/0i0E81qjdTgPXZVz4iERjA3
	 B0DfaBjkfDTYREEwP3ikg9Ogb0Q/v09j59bAEtr2xCISKXWpmBwFbFhpiVUIynMzOmot+
	 0O4VHERZpPdMaaIFURIbyQKK97vMGqoCio7uaLXh79uAWSwhGJcjLSV6AghCaVu0ZOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798768910;
	bh=TVuFnhvx+XvnNXseGK/iRxAtQBMv/W5En9eDb/JsTBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l5aDvRkXLnLC9eDOyQBFSaW7T8PKF7TzgiZa0N9tTiTvzCNdsW0eFwHf98nyjt9jz
	 TZb0TKGlU/3ztviR9oQiMaNl5LdU5luYwRCGvK6LZflOveGTv+/DgrwaxtrAE/uJHJ
	 HHAXaykaYk1jeOewd4SGNw00NL0piK08bixEEU6yCuJ5tv9vUAHNAcIHPmmvG6cPBp
	 XUQbzGeTjCiYCWvbjNnLhWfhVUDyOLgyqRnaamHteT/TmBAy1MQrY8b8gWTlvsCqsP
	 +E/wFPV6KjdWUlIgR3AvZyFxbIYOEqO8Gxdf6GMpTr56rcSk49JiRnnwq77bF80qQd
	 vdPEEYS/V7DmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C622E40624;
	Fri,  1 Jan 2027 02:01:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8308B76B
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 754126066A
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D8Ssmdbxej1Z for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 02:01:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 193AA606FF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=I0VZEC04
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 193AA606FF
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TVuFnhvx+XvnNXseGK/iRxAtQBMv/W5En9eDb/JsTBQ=;
 b=I0VZEC04KJyexJB4J/Xtb7Vadlp1P7ZyLwUUxAECkhuZ6U0zKXRFT7Vu59dnjEkC446Kj9s34GNMNRplqNOBjPbdSGOZsXtWG8YzO4lf1Wp3EzAkv9ifYGbNUkCdVzYk/IwT6eYP3PKdfjTLjRCkzY0Qs5W/dQdwvK9we0cZhpr7h+kzZJJjQBJz29IqDcWn4vk6rGOhn8UKvCj00CEEvi0s89LwKzuYlGpfG9JBIBknwLQjMmnaySCyrUM+KbGB5GgVnmjDgWKB1e2vSHkaLCXYDD04sP7im2ykQaVkBahF8NAyhzcTpndXbaqW7dVshaqpOMdVwknk/93WFdLuJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AS8PR04MB8230.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 1 Jan 2027 02:01:42 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 02:01:42 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 01 Jan 2027 09:56:55 +0800
Subject: [PATCH 4/4] arm: armv8: support frame-pointer stack traces in SPL
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-dump_stack-v1-4-4995fb517cfb@nxp.com>
References: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
In-Reply-To: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2PR01CA0198.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::7) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AS8PR04MB8230:EE_
X-MS-PublicTrafficType: Email
client-request-id: e9c6396a-b441-4a07-9745-70720fb5ec6c
request-id: 144e6079-1464-4314-96e6-08df67ab2e12
X-MS-Office365-Filtering-Correlation-Id: 144e6079-1464-4314-96e6-08df67ab2e12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|366016|7416014|19092799006|1800799024|56012099006|11063799006|261009223027099003|261009221227099003|6133799003|22082099003|18002099003|261022075727099003|261022105027099003|261022115727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1hK0bzl6Ys9JRviyjnXFVePTQrBxTNTh1tFLa+oiENePh+0Ea/OWjec8XI/xo9frbMoMBxNNUgJigpzcOdN0BRdVzWiLJrsiQScL/VjwyoppMkrd3xCPhBT0AP9C2goIJ0Y+MPzoHVBZaUXbWraupRAIBicH7OtTtmWtkL3dJjBwXgWTwc3L61O1l9tfmZBlVf8KfBASk05KRXpmZsRrzPgJ+oEgrjvhPem3lOyF6Znlmk6Z0x9ylc+UeJlp0qVlmLycnAngSfDGJx4gTw4zn9uYO47tEgol48BgKrflsrqzWnCt46iNbrQHC2Ya4PWrB6qzIAIBvyMR7Ie8x/wm52zHmKDE1N7Tgme7i7uqWF4wSRGHQp0gNY7GZqyM+OfXROdNmd5Q3tObWBcA9/4kgWV1k8KWjw00hhutOOVvupt5uf25TLTjNlDvIWrUglq2SVqpOqOmeUA4KOudrbbfzbFOrgl9LVEBq1b9K7dYcUP5CSpT4rppTLfxi9Re9bM9ItKGo/6lq8+MCmBhm14tph8Iq8wrb7M0JELPdM7huRXGXqr8SKo+tjpzzKtfcWIeX6WXT6yAQMuetl6zffrSrXDBw5pizvkEXMp0no3J14whm3+dIZzVVkc/8VRsG5cxMGZIP9G0NuyaANAxZXFqSg7GwfTofti0ZpBUewRrfsw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(7416014)(19092799006)(1800799024)(56012099006)(11063799006)(261009223027099003)(261009221227099003)(6133799003)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261022115727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RDJZK0FpdHBSeEZrUjQzRjZIeHZIaERGUnNHT2tjKzRCTURpMEdUTkY4VlpV?=
 =?utf-8?B?UkYyZk1oNnpqWk8yYlJCSmNtaUt6UHdQVFlWZmcyQ3hPN1lvM2EwTWw0UkpL?=
 =?utf-8?B?R0JGQ2thWklMUExFU0ppMlZZY2FhMzN3b2xmaFNPMmF2T0duV1hNbWVjbDM3?=
 =?utf-8?B?QlFVYmNnQk1EUDZNNXNISW9ZNm1ERUxTTzA4OXpSNDBvN1g5VXQ0cXBIVUt6?=
 =?utf-8?B?UlIxWjBtQ2pkOTBlck5xQlJPUFZYWEcrelpxbHY4Sk1KZS81M3BKU2FFSmc5?=
 =?utf-8?B?b0ovYzNHbThKVTJuRDZlcnRUK2FIc0g4c3NyS0l3QzBlc3VjeDlOdnM2dXlq?=
 =?utf-8?B?ZjV5TjlvN2xxOStPSE1CaFY5LytkcTN3Ly9URDhIY1YwWFZFbzlxYS9BdVNl?=
 =?utf-8?B?ZTJoS2pYZWRGaldOSm91T0krakFMWnNTSzBEcS84WnZQYVZ0RmRnZk1RRlY0?=
 =?utf-8?B?THpaVE00ZFVmd29abVNoMmMyRE1RK0hnTTNLQ3NPOERxa1ZFQXFsQ2gvU1N1?=
 =?utf-8?B?Qis3SThpSVc2Qk5tZSs5cmQzQjZPcGNlWVR3OHJ0ZUtDcXl4MUR1WnZlZzFX?=
 =?utf-8?B?WWNmZFBGWkdQcnp6L1pjc1hucDJKbDNIbU13QkZ2RVBkUmJWY0U0RWNFbTRK?=
 =?utf-8?B?RXo5RkVBQzFBYnF3T1poNnN0MUNOYktMdjg3U3hSUWtNRkU4V0laTGxvOEtu?=
 =?utf-8?B?YTlBbnBRakthdWRoUS9GOWJ1aTRKNTBvN3ZFNW5OM25jOE1YVWQrVWVVekdL?=
 =?utf-8?B?Vjg0TnpCMy9UaExXNTUxdWRmeXhkazdkOXlKMXE0RVhxVE1aYnFUWDN4eExl?=
 =?utf-8?B?S1hiQmdQd0JzR2p4OXJKci9zNFE5ZVB0WVBNS1JvaVMvY2ZNR0RTQnVFTkt0?=
 =?utf-8?B?Uk43dlQzZ0ZaVmxFOTk1N0ZGek1yS2ZTUFk1SWY5eHhPTG5lVjI4dVcvWkdU?=
 =?utf-8?B?bW5Od1l3L1BLMTdlYnFiR3lTR0hndlVBTWVmUHdyeEt5eTA2MTRSQ0s1RVN4?=
 =?utf-8?B?aUlGL0dscEdUVWxjS1Z4cGlxVnRFamFsZHRzU3ovTWFkWmg0OFpSQjQ0SFE3?=
 =?utf-8?B?WFZLb25mUWk2Z3JxRlhmaERBNlJMQ2djV2NvemVOY3RuaHA5OEtVRlZGakxZ?=
 =?utf-8?B?OW41Q3dpOFQ5MHpEdzFRbzB1RFdIdWJTMUl3WnIvdFBYQisyNDIxTythcWhx?=
 =?utf-8?B?dFJkdklKS3lXYVFCVVkzcm9aSnVSUStnaVEweG9vNjZhUnllU2dFdXdnNVBk?=
 =?utf-8?B?ZUNmNEc3WmRvTEtqN1I0cFl2aGJCYkFDNFRGM2IwU1FYNFBoQmZpMWZBTllH?=
 =?utf-8?B?MG5Eckx3R2RrVS9qYUJxN1RZWTNXVk5nZ0V4bmVyWEJyb0YwRjdTczlQbFll?=
 =?utf-8?B?QW0xbnZPMnlwN09ERWpiN1A2ZGFhcG9aL2ZaWFN0ejM0THBrWGQzamJYTFcr?=
 =?utf-8?B?TGJ2cTF5RWpJaEZuM0xzVWF3eW5hSVRobGRod2k4NXZDWUpMaXdiNnZMOEoz?=
 =?utf-8?B?VXNrclJFWTRmbjg2QnhwZ3RBeWJJM1IrcEFyUy9VcEJYdjNWUzFjT2g3cStN?=
 =?utf-8?B?KzhTUzZQdkVPdng0YmJ3NXZxUnlkaGxYaUV3R1RGeXdVK0dGZGRsay9lR1Bt?=
 =?utf-8?B?VC9EWUxXOElzOFBJeWhNM2NPV1R4clJVclFTTTIrRmQ2T1RaSnFLYmVad0Fi?=
 =?utf-8?B?ZU5semY3alRZb0JKa3pjaDYzYytuL1gxRUdiL3plTFFRcXNSMmpyczNWQ2Ex?=
 =?utf-8?B?M0NnZW1vdGZIaDgzWFRKeVU3MTFBYkVjWW8zc0hpN3hULzBSekZWR3NVY0dP?=
 =?utf-8?B?ekh2ejMvOUk3UEZNVGJVV0dFYUhmeWh0K29FbTQ4NkYvOWovNDNlMWFWNTNp?=
 =?utf-8?B?ZVJrcVI5ZjlsVEtzMTJJekZDZll5Nk5XWk96R05DaWs2YlJRSUhxRmcrV0t2?=
 =?utf-8?B?clJwSE1NWkRqcWhKb2d5MitZL0lBK3dyaWprUVZ3ZFJobjFFelVWblNKK2Nj?=
 =?utf-8?B?SDFKZGxnRGRxT0NDNWhhdzc4b21qT014ckJ4Z25pM1M4L01KMDBFZHlBek1j?=
 =?utf-8?B?M0xGdWJ0WHYrZ01iZk9PMkcwbU93VUFqL1gxYkdYWUpQL1kybStrNjkycWsv?=
 =?utf-8?B?NXBNNjFIeDhBaUF6T2FTZkZBdnZMamtFcXgyYSt3L3RZV2dzVklCRlU2ZnMx?=
 =?utf-8?B?WG13ZUZnMVIwUXE4R28wendSSzVaTDg0Z2wwRTBHL2RCd1UxL2Z4OUtXZlRv?=
 =?utf-8?B?RHRaU3N1TVV0MXV0M1pPamZXTXZBVTZ4dEpWNFJsYklmcHVzcThMVXRXZVVW?=
 =?utf-8?B?azdPZzVUMTlwWGx0VTQ0WnNnM1FHOFVpRjhzUnB0Tlg4NmlCbXQxWGpLdi9z?=
 =?utf-8?Q?hbelca3iL64VEZQs6mbe53w+1eoT/+YfQIY3q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 144e6079-1464-4314-96e6-08df67ab2e12
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 02:01:42.0962 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RojeFSvMWEplQuPbWochLUrllkbOrp9KesToXA1UgROydeGIZePiMKWNYF829YT10dElddtUSRREkCv5sAI5HFokfAaTtlRMCJrsVqzmBscMld1ND+p1hmYD1hXatdr3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8230
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Fan <peng.fan@nxp.com>

Enable the same unwinder with SPL_FRAMEPOINTER when the serial console
and exception vectors are available. Bound the unwind with the active
stack top, which is the GD address both before and after the optional
stack move.

Use the SPL text bounds and link base for symbolization.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 Kconfig                           |  1 +
 arch/arm/config.mk                |  2 +-
 arch/arm/cpu/armv8/u-boot-spl.lds |  1 +
 arch/arm/lib/Makefile             |  4 +---
 arch/arm/lib/crt0_64.S            |  7 ++++---
 arch/arm/lib/interrupts_64.c      |  2 +-
 arch/arm/lib/stacktrace.c         | 22 +++++++++++++++-------
 doc/usage/cmd/stacktrace.rst      | 14 +++++++++++---
 include/dump_stack.h              |  2 +-
 9 files changed, 36 insertions(+), 19 deletions(-)

diff --git a/Kconfig b/Kconfig
index 9a405c5cf33..2279897d3bf 100644
--- a/Kconfig
+++ b/Kconfig
@@ -194,6 +194,7 @@ config FRAMEPOINTER
 config SPL_FRAMEPOINTER
 	bool "Build SPL with frame pointer for stack unwinding"
 	depends on SPL
+	depends on RISCV || (SPL_SERIAL && ARMV8_SPL_EXCEPTION_VECTORS)
 	help
 	  Choose this option to use the frame pointer so the stack can be
 	  unwound if needed. This is useful for tracing where faults came
diff --git a/arch/arm/config.mk b/arch/arm/config.mk
index d65a5bf1f9a..60ed575a82d 100644
--- a/arch/arm/config.mk
+++ b/arch/arm/config.mk
@@ -27,7 +27,7 @@ ifeq ($(CONFIG_ARM64),y)
 PLATFORM_RELFLAGS += $(call cc-option,-mgeneral-regs-only)
 endif
 
-ifeq ($(CONFIG_FRAMEPOINTER)$(CONFIG_XPL_BUILD),y)
+ifeq ($(CONFIG_$(PHASE_)FRAMEPOINTER),y)
 PLATFORM_RELFLAGS += -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer \
 		     -fno-optimize-sibling-calls
 endif
diff --git a/arch/arm/cpu/armv8/u-boot-spl.lds b/arch/arm/cpu/armv8/u-boot-spl.lds
index 39020a1fddd..a578757b9fd 100644
--- a/arch/arm/cpu/armv8/u-boot-spl.lds
+++ b/arch/arm/cpu/armv8/u-boot-spl.lds
@@ -28,6 +28,7 @@ SECTIONS
 		. = ALIGN(8);
 		CPUDIR/start.o (.text*)
 		*(.text*)
+		__text_end = .;
 	} >.sram
 
 	.rodata : {
diff --git a/arch/arm/lib/Makefile b/arch/arm/lib/Makefile
index 0bf40df991d..4a0f603a146 100644
--- a/arch/arm/lib/Makefile
+++ b/arch/arm/lib/Makefile
@@ -72,9 +72,7 @@ endif
 obj-$(CONFIG_DRIVER_GICV2)	+= gic-v2.o
 obj-$(CONFIG_GIC_V3_ITS)	+= gic-v3-its.o
 obj-y	+= interrupts_64.o
-ifndef CONFIG_XPL_BUILD
-obj-$(CONFIG_FRAMEPOINTER) += stacktrace.o
-endif
+obj-$(CONFIG_$(PHASE_)FRAMEPOINTER) += stacktrace.o
 else
 obj-y	+= interrupts.o
 endif
diff --git a/arch/arm/lib/crt0_64.S b/arch/arm/lib/crt0_64.S
index cadcd3c16b3..c1196056be9 100644
--- a/arch/arm/lib/crt0_64.S
+++ b/arch/arm/lib/crt0_64.S
@@ -54,8 +54,6 @@
  *    RAM (for SPL moving the stack and GD into RAM is optional - see
  *    CONFIG_SPL_STACK_R). GD has retained values set by board_init_f().
  *
- * TODO: For SPL, implement stack relocation on AArch64.
- *
  * 6. For U-Boot proper (not SPL), some CPUs have some work left to do
  *    at this point regarding memory, so call c_runtime_cpu_setup.
  *
@@ -83,6 +81,9 @@ ENTRY(_main)
 	ldr	x0, =(SYS_INIT_SP_ADDR)
 #endif
 	bic	sp, x0, #0xf	/* 16-byte alignment for ABI compliance */
+#if CONFIG_IS_ENABLED(FRAMEPOINTER)
+	mov	x29, xzr			/* end of the initial frame chain */
+#endif
 	mov	x0, sp
 	bl	board_init_f_alloc_reserve
 	mov	sp, x0
@@ -171,7 +172,7 @@ clear_loop:
 	mov	x0, x18				/* gd_t */
 	ldr	x1, [x18, #GD_RELOCADDR]	/* dest_addr */
 	mov	x29, 0				/* frame pointer */
-#if !defined(CONFIG_XPL_BUILD) && CONFIG_IS_ENABLED(FRAMEPOINTER)
+#if CONFIG_IS_ENABLED(FRAMEPOINTER)
 	mov	x30, xzr			/* board_init_r has no caller */
 #endif
 	b	board_init_r			/* PC relative jump */
diff --git a/arch/arm/lib/interrupts_64.c b/arch/arm/lib/interrupts_64.c
index fb7c613fa5b..641dffc0b12 100644
--- a/arch/arm/lib/interrupts_64.c
+++ b/arch/arm/lib/interrupts_64.c
@@ -95,7 +95,7 @@ void show_regs(struct pt_regs *regs)
 		printf("x%-2d: %016lx x%-2d: %016lx\n",
 		       i, regs->regs[i], i+1, regs->regs[i+1]);
 	printf("\n");
-	if (!IS_ENABLED(CONFIG_XPL_BUILD) && CONFIG_IS_ENABLED(FRAMEPOINTER))
+	if (CONFIG_IS_ENABLED(FRAMEPOINTER))
 		dump_exception_stack(regs);
 	dump_instr(regs);
 }
diff --git a/arch/arm/lib/stacktrace.c b/arch/arm/lib/stacktrace.c
index b7e1541eabe..ea7f66e36d1 100644
--- a/arch/arm/lib/stacktrace.c
+++ b/arch/arm/lib/stacktrace.c
@@ -22,20 +22,28 @@ static bool print_stack_pc(ulong pc)
 	if (!IS_ALIGNED(pc, 4) || pc < start || pc >= (ulong)__text_end)
 		return false;
 
-	printf("  %016lx\n", pc - start + (ulong)CONFIG_TEXT_BASE);
+	printf("  %016lx\n", pc - start + (ulong)CONFIG_VAL(TEXT_BASE));
 	return true;
 }
 
+static ulong stack_top(void)
+{
+	if (!gd)
+		return 0;
+
+	/* AArch64 SPL sets SP and GD to the same address on both stacks. */
+	if (IS_ENABLED(CONFIG_SPL_BUILD))
+		return (ulong)gd;
+
+	return gd->flags & GD_FLG_RELOC ? gd->start_addr_sp : 0;
+}
+
 static void unwind_stack(ulong sp, ulong fp)
 {
-	ulong top;
+	ulong top = stack_top();
 	int depth;
 
-	if (!gd || !(gd->flags & GD_FLG_RELOC))
-		return;
-
-	top = gd->start_addr_sp;
-	if (sp > top || top - sp > CONFIG_STACK_SIZE)
+	if (!top || sp > top || top - sp > CONFIG_STACK_SIZE)
 		return;
 
 	for (depth = 0; fp && depth < 32; depth++) {
diff --git a/doc/usage/cmd/stacktrace.rst b/doc/usage/cmd/stacktrace.rst
index 571dead3f10..054556841db 100644
--- a/doc/usage/cmd/stacktrace.rst
+++ b/doc/usage/cmd/stacktrace.rst
@@ -26,12 +26,20 @@ Use the matching, unstripped ``u-boot`` ELF to decode them, for example::
 
     aarch64-linux-gnu-addr2line -f -i -e u-boot 0x0000000000012340
 
-Only U-Boot proper's relocated main stack is unwound. An early exception,
-another stack, or a damaged or missing frame record can limit the trace
-to its first address or leave it empty.
+In U-Boot proper, only the relocated main stack is unwound. An exception
+before the stack or console is ready, another stack, or a damaged or
+missing frame record can limit or prevent the trace.
 
 Configuration
 -------------
 
 The command is available on AArch64 with ``CONFIG_FRAMEPOINTER``
 enabled. C code can use ``dump_stack()`` from ``<dump_stack.h>``.
+
+``CONFIG_SPL_FRAMEPOINTER`` enables ``dump_stack()`` and exception
+traces independently in AArch64 SPL, with no shell command. It requires
+SPL serial support and ``CONFIG_ARMV8_SPL_EXCEPTION_VECTORS``. SPL can
+unwind its initial stack and the stack used after optional relocation.
+Decode these addresses with ``spl/u-boot-spl``, not the U-Boot proper ELF::
+
+    aarch64-linux-gnu-addr2line -f -i -e spl/u-boot-spl 0x2049a000
diff --git a/include/dump_stack.h b/include/dump_stack.h
index 883c9d71dcd..44b8847db51 100644
--- a/include/dump_stack.h
+++ b/include/dump_stack.h
@@ -4,7 +4,7 @@
 
 #include <linux/kconfig.h>
 
-#if defined(CONFIG_ARM64) && !defined(CONFIG_XPL_BUILD) && CONFIG_IS_ENABLED(FRAMEPOINTER)
+#if defined(CONFIG_ARM64) && CONFIG_IS_ENABLED(FRAMEPOINTER)
 /**
  * dump_stack() - Print the current U-Boot call trace
  */

-- 
2.51.0

