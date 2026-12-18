Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993D2606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AFYrav8Y;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Gv5ZuN0+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23A3541081;
	Fri, 18 Dec 2026 17:50:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CznB18Ocv7gN; Fri, 18 Dec 2026 17:50:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E803240C75
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797616221;
	b=F/Hn7Lr/DyLmBopEQYolC3g66y3Jy7GdjvSNeSWKSZ5/bW5vzwwEKM3+18zItfHOI8jf
	 cs/crCLFCRAPTh/AiNEqhUuUaHRtI6b+kuNZUIhusuTTsx6+Db0SBzCny0s2j0tSAW12n
	 C3JD9K74xYeJpVGDasion6I5TfsVaqtXZlneKxkFOtvVLa2rTswwPB9XbhO/u0CB+NTGX
	 em7XGfs/2wt8oRc79vWz3mJ0cUTalQliar1sBRLPxhMi5uS392vTATGVf2gvID22VywKw
	 iALJk7IBKGv2mvML4+EyAQm9538Dx8Md7OSyxnATcas3CA/wrnivNvy7sIEsn9BBH7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797616221;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T1+Kjlpc3rPyU0ZONuW1SqJixwj5Pd9dk/yFsHg5rok=;
	b=a8FTN8hRUV/IqYK56vcNjIrVgz/Ypql1fKbxnyhKHmd78WlkCPZMYMW3AZgHgSuTkNVP
	 vTzDCU8q/AowA2blpZbZHa7PcZL06rVv7JKB1E+nOs6nvgFrpw3L2Ivwf9gMnf1ZCE3kQ
	 vC4UsUGoO/tPoetvWJdGgm9cWW9og48wEUXh9D8fjlMKLWcgd+wDOHSxOTIRA+Go8GNup
	 McyqQRGSDAxBWPmPCtFD2O77S51IjMuP7214pjX+PKxxiJ3oAB2n0oFS7adCQzi8F8aGx
	 0hSt/B964ASa+fvkrSXbQPx8QyX9p9Xk+xM8KflBa4J0XD0TPSNcsbtPiNa75Gwru/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797616221;
	bh=T1+Kjlpc3rPyU0ZONuW1SqJixwj5Pd9dk/yFsHg5rok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AFYrav8YarzTEHpKI7qD3u/pNdo5aSZLkO4G0PkdvzrudqzmSiUf2z1xNNpjhw1bB
	 dXbuLOaEVzMVobTOK6/X6zoiy2w/g4TmIRrKX1IA5dMQZPvEiQggxXFMFXp7sGJ0dN
	 pOf9nI7SHPGWdTsIUDFUBv8nhIeyca/CcfE0wHpH502YVBUZP94NKuL8tga+rObtbF
	 C563C44UCeXZg6OXctSbtuQ9zvM57FqvhEHuPUPSakYq5A5LNFv1rDb6IAF22LmmQk
	 /+52v9dyzPDMjP4qXHdRCnk/CWHzcPYQXOL+b86LVSycbZXoBXTpQGcEJ4y+13wqTp
	 M65V9HJoIcICA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E803240C75;
	Fri, 18 Dec 2026 17:50:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CBDC364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6304F606EB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4-wVqM3i5BtW for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:50:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAF42606BF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Gv5ZuN0+
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BAF42606BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T1+Kjlpc3rPyU0ZONuW1SqJixwj5Pd9dk/yFsHg5rok=;
 b=Gv5ZuN0+WQySyaEl34SHBpIWcDBaByLQUWbMdKIWiWfeqYYMvTOZ/RHn5M+HyUaC7q4PFrkkdB5CQMSMtoBPtiHT0lIw6wDAJvQ51nTIqD6Un6itsVMl5y+6E9NZMqX+5uQl60pjIl79YIReZNsl8dPiDugLQ4X8wmA778tH7O4MKLqvKc8v4iHO05QehwpLzVTto4/v6cvIKQvkWHCnUjm0VxkLxs/u1Q88dJMP4b+XMnezWB8th1DNcAegoZlrXadWGBlOPB3FztaEiNGE4kIpcUHzxotZNS4KByl8+fu9gC2UNR/OHmkq715GBlTnGYHFP1GIHvs2nR3hwR9T8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by PAXPR04MB8489.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 17:50:11 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:50:11 +0000
From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
To: u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Conor Dooley <conor@kernel.org>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v5 2/2] doc: board: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
Date: Fri, 18 Dec 2026 19:04:08 +0100
Message-Id: <20261218180408.1050541-3-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218180408.1050541-1-marouene.boubakri@oss.nxp.com>
References: <20261218180408.1050541-1-marouene.boubakri@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0023.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::10) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|PAXPR04MB8489:EE_
X-MS-PublicTrafficType: Email
client-request-id: c2ca9bac-ca07-46ee-aea4-cf2b183e2a63
request-id: 53e75156-3500-4423-ab89-08df5d2f5cab
X-MS-Office365-Filtering-Correlation-Id: 53e75156-3500-4423-ab89-08df5d2f5cab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|376014|23010399003|366016|22082099003|18002099003|261102130727099003|10067099003|261021121427099003|261021123027099003|261022115727099003|261102124527099003|261022075727099003|261026140227099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: D9TSbNvk+kbA9PaFhc3YOlbw98Nd/q7NX4S+lQBXr8FtzJYlCypfL2EY9l36AupoqBmPkShcsVqZUNEYvE1Dx8ziF3pBscJWFMUWD351kty+NHXocAuADP5E/dYQd5EKBoF/0QIa4UgKFhl5TWE/Xo8Du67cKL4WhQdQ7IQCYhXPZzpBR2ADcTc7lWC2czYlJ0TfQ8FgD8bytKLJkRpeTuiH+uuR7x+JhvfpsPIBrlmdmj3aXGorn5DK+kXaBLDBq+YCr+35R4M3t16ksAaoRBq38G7irFZ4ZNbk3qE/QTI9ITi07WCnikRz22YjlQh9+9L2z7zkdQ+BxhUuzmFHT7xckslBttdBWe1U49dtU9A1yTL0iBJSRSNrwqCdiL/azlQo0g5NENw5AwcNVsS0WahAn5o2RZ5L5203AWD3FwLvTQw0rpsauATieOyr/kLe1ZugproYS57yFCXRZAMwAHMfVCQH84bo9WhQDkbCQelIxjLFrdYA2o4rxKm9SLN8XA1y88Ywkrn2fLxfdV3fH8TJrlwzag41b/3qiN8lzYplQ3KAiMND2NAE+yBTEp6B54oSHnnKs21BopHF5UK/X7ThdghqGbfDPynxt67olhEXe1WxadNlGg0jm6TFxHLdStw+gh9WA9C2oYwEBL7UIFSPWxw6uYvlDXewdejybng=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(22082099003)(18002099003)(261102130727099003)(10067099003)(261021121427099003)(261021123027099003)(261022115727099003)(261102124527099003)(261022075727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qZNclOFkGLrcfHpYix09rE89j0ZmEIRU7dHb3NlXA4tNUK9uenX1zhPcidn0?=
 =?us-ascii?Q?xE9ybdteFD/h396wV7gZgq6fYWN3dvHVlWygo/Opy88PszCOUKlaxgjklYhB?=
 =?us-ascii?Q?qzk3Yo9WUqgbbNpxHM4mR6kRKD8zacn1JxIvnkB6ZbFrVRaYqY42LJxtZvja?=
 =?us-ascii?Q?qsTsxUE5F/+nTkS9krjDyDIRCPFm+JZF3A89KssHUKrKoi2soI3zSJkevH87?=
 =?us-ascii?Q?Uh8yUlOxP0REr4pevFAjFi2LAO6wCJvwlnVCmnIFbCscnjbOOzkvQeXybjjN?=
 =?us-ascii?Q?v5MFWskmfvPuA/oySnExeQIR76uboFLbahydLp9ePZLGGE4xFL1WMBCYg5dO?=
 =?us-ascii?Q?wIqlMiSXWCkt+jgJxScU2o5GmoWWWUezz75PSlm21aLgcRYpqRbRcm2x7BE2?=
 =?us-ascii?Q?oeUfaFrOQbqrxHojghhMixE738uq1ROp/LkAOJXAppnl3Zw43cAIwaS7EodD?=
 =?us-ascii?Q?s+PP7/qkL3fF50CYdGKj6fL9dKEkXII99kl4B81978IsCF7ZB/MZDM54jmjl?=
 =?us-ascii?Q?DDaZw5Vz4lLBrZLCf2s75F9Fga3mM6O/hYt8nmgYE341ppcjM4vAvmC7TtGT?=
 =?us-ascii?Q?OmqpWIomlfmniW6TeBWbOiOYPElLU4CrMOJcgyCSyMzyaoPlAzR+eB2DtQ7M?=
 =?us-ascii?Q?cGFgCw8B6HMGwN40JQoyHQ4xi526N8e8n0jrRwG9TTnTL2ZChnYbWGLfq2m+?=
 =?us-ascii?Q?1vqON7M2dAFW73pok84UoS2ywY7I+D7iYiIIpmwwLUxcUucKuvFNFX3umYdY?=
 =?us-ascii?Q?W966UAMV9P1Z08PBRxPru2Uoq05ms3AsAxQuxbEhsshZ+rz1HBjj+NBVMPKw?=
 =?us-ascii?Q?NJHLgnUzebfzC5fs5Btw9snNDkzzYZKM1a9EiVTq021+2rpj+fIYB/S2MU6c?=
 =?us-ascii?Q?4urGyidKCV1lS+pi2xV0N0/ulr/RkJ8InAFwJIMvpU2YXdjKgvJNED7jAARr?=
 =?us-ascii?Q?gecedRKTj587i5UL47is+zWzayHrTuhJPO3NBHH/iM238oNtaNalURTess/P?=
 =?us-ascii?Q?8BjhbuzxDQdGtDTX4hxArh8DWjehGpFRN1PIwehCW+XEA/Y0+VTujOdDai9l?=
 =?us-ascii?Q?Kab5WYWhcR+xI7wvCS9oh5WnGjgaZ60nb1fwt1kIHuZGcHJJEApXOhKSoi+U?=
 =?us-ascii?Q?yAPRTVy+wUnUd1nLCzjbBVPPRZY3Rfus/AjM/b4wowb3rtvDZDtChJhaDjuf?=
 =?us-ascii?Q?B7Mhs0979eFWtGY6rTkyMlo3zoORAsX8vrPj00/mmK6KC4mrnV6vHcRmT2VL?=
 =?us-ascii?Q?H47OSTYlS3yNCjnWR2KSDgsnOJSLneXMWSgsVXhVsowiQIIRBsqRcVknWF3j?=
 =?us-ascii?Q?6BhbGB/LF/SMBFRANEvt5pPPl4n8j9YoXhnorQ5e2YVHWEtDipiVcVzMTrH1?=
 =?us-ascii?Q?/iOlHf2finMbp/ltEzIWU4zdE10EhJIdICc3GCPAbXeMpSKImJAyj1fGeTvm?=
 =?us-ascii?Q?8o8l5LKFrlw2TJ/5rvFIi+fn5vuniF0H8rIYdD/k60nyYTJnnGTseOmUFCPV?=
 =?us-ascii?Q?0LzH2LezCdrMqooPDRiNTOUiucXdUzSHRdvD1dl/pSkvoipV04Qt7FZpsdQa?=
 =?us-ascii?Q?22X3RMDmodNXaDThtkN3pcmqc2yKPcezTrnmhP3QP4N1DxO44gevhC4sjb04?=
 =?us-ascii?Q?ZAQALjYnxFVcyVlLJ/hVRhPhZs3SJTPdhzTprRLzuFCMuDk6duHDBzYpVXwG?=
 =?us-ascii?Q?5M+v/sTEoS8pT531Rwk3UJhbB6qNuwW8rqQEdIE7nJzmBSrRm+KDsUflRJzf?=
 =?us-ascii?Q?SqozpzgkUpuwPhMGqSDCyA7amb4rN6EVjrjAvf26bpxdBtZJItWqKpoB73tc?=
X-MS-Exchange-AntiSpam-MessageData-1: JvBN6YGDzMINtA==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53e75156-3500-4423-ab89-08df5d2f5cab
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:50:11.0915 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kr7jq91p/8fkgAOzO3NykC+FiA2WeJd5Rl/L1Vntt7fq2kFtVHeZodXn9wkjM2hGTrg2b8FglrOEwCLPeutAISHmyWbWMeQg/tWcGgQAzA/UodMIClosHoYDQfoO9WtGO9VYbZjmMTpwFbtdxzzyOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8489
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,T_SPF_PERMERROR,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the two boot flows, the memory layout, how to build U-Boot for
the cv64a6 and cv32a6 configurations and how to prepare the SD card.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>
---

Notes:
    Changes in v5:
    - Rebase on u-boot/next
    - Booting section: replace the example log by the one captured on the
      board with the EFI loader disabled, and drop the sentence about the
      EFI boot manager
    
    Changes in v4:
    - Rebase on u-boot/next
    - Building section: add the command that builds the 32-bit OpenSBI
      fw_dynamic.bin for the cv32a6 SPL variant, with the ISA string of the
      core, and refer to it in the payload variant (Raymond)
    - Add Raymond's Reviewed-by
    
    Changes in v3:
    - Booting section: replace the example log by one captured on the board,
      which boots Linux through standard boot and extlinux instead of
      stopping at the U-Boot prompt, and document that OpenSBI does not
      print its banner by default
    
    Changes in v2:
    - None

 doc/board/index.rst                     |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst | 187 ++++++++++++++++++++++++
 doc/board/openhwgroup/index.rst         |   9 ++
 3 files changed, 197 insertions(+)
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst

diff --git a/doc/board/index.rst b/doc/board/index.rst
index cc1d181a8e1..e307ce53a64 100644
--- a/doc/board/index.rst
+++ b/doc/board/index.rst
@@ -45,6 +45,7 @@ Board-specific doc
    motorola/index
    nvidia/index
    nxp/index
+   openhwgroup/index
    openpiton/index
    ouya/index
    pegatron/index
diff --git a/doc/board/openhwgroup/cva6_genesys2.rst b/doc/board/openhwgroup/cva6_genesys2.rst
new file mode 100644
index 00000000000..087d8ca425a
--- /dev/null
+++ b/doc/board/openhwgroup/cva6_genesys2.rst
@@ -0,0 +1,187 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+CVA6 APU on Digilent Genesys 2
+==============================
+
+CVA6 is an application class RISC-V core maintained by the OpenHW Group. The
+CVA6 APU is the FPGA SoC built around it in the CVA6 repository
+(https://github.com/openhwgroup/cva6, ``corev_apu/fpga``). It targets the
+Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a Xilinx
+SPI controller connected to the SD card slot, a Xilinx GPIO block driving the
+LEDs and a lowRISC Ethernet controller.
+
+Two configurations of the core are supported:
+
+* ``cv64a6``: 64-bit core, ``rv64imafdc``, Sv39 MMU, 1 GiB of DDR3
+* ``cv32a6``: 32-bit core, ``rv32ima``, Sv32 MMU, 128 MiB of DDR3
+
+Boot flow
+---------
+
+The boot ROM of the CVA6 APU parses the GPT of the SD card, copies the first
+partition to DRAM at 0x80000000 and jumps to it. Two boot flows are
+supported from there, selected by the defconfig.
+
+With the ``*_spl_defconfig`` variants, the first partition holds the U-Boot
+SPL::
+
+    Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI (fw_dynamic) -> U-Boot (S-mode) -> Linux
+
+The SPL loads ``u-boot.itb`` from the FAT file system on the second partition
+of the SD card. This FIT image is generated by binman and contains OpenSBI
+``fw_dynamic``, U-Boot proper and the device tree. The SPL runs OpenSBI,
+which in turn starts U-Boot proper in S-mode with the device tree taken
+from the FIT.
+
+Memory layout::
+
+    0x80000000  U-Boot SPL
+    0x80100000  OpenSBI fw_dynamic
+    0x80400000  U-Boot proper
+    0x81000000  SPL BSS and malloc pool
+
+With the plain ``*_defconfig`` variants, the first partition holds OpenSBI
+``fw_payload`` with U-Boot proper embedded as its payload::
+
+    Boot ROM -> OpenSBI (fw_payload) -> U-Boot (S-mode) -> Linux
+
+U-Boot is then entered at 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and
+uses the device tree handed over by OpenSBI, which is the one the boot ROM
+provides.
+
+Building
+--------
+
+SPL variant
+~~~~~~~~~~~
+
+Build OpenSBI for the generic platform first and point ``OPENSBI`` at the
+resulting ``fw_dynamic.bin``:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic
+    export OPENSBI=<opensbi>/build/platform/generic/firmware/fw_dynamic.bin
+
+Then build U-Boot for the 64-bit core:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+For the 32-bit core, build a 32-bit OpenSBI. The cv32a6 implements neither
+the C nor the F and D extensions, which the default ``PLATFORM_RISCV_ISA`` of
+OpenSBI enables, so set it to match the core:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv32-linux-gnu- PLATFORM=generic \
+        PLATFORM_RISCV_XLEN=32 PLATFORM_RISCV_ISA=rv32ima_zicsr_zifencei
+    export OPENSBI=<opensbi>/build/platform/generic/firmware/fw_dynamic.bin
+
+Then build U-Boot:
+
+.. code-block:: bash
+
+    make openhwgroup_cv32a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv32-linux-gnu-
+
+This produces ``spl/u-boot-spl.bin`` and ``u-boot.itb``.
+
+OpenSBI payload variant
+~~~~~~~~~~~~~~~~~~~~~~~
+
+Build U-Boot proper alone:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+or ``openhwgroup_cv32a6_genesys2_defconfig`` with a 32-bit toolchain. Then
+build OpenSBI ``fw_payload`` with ``u-boot.bin`` as the payload:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic \
+        FW_PAYLOAD_PATH=<u-boot>/u-boot.bin
+
+For the 32-bit core, use the 32-bit toolchain and add the
+``PLATFORM_RISCV_XLEN`` and ``PLATFORM_RISCV_ISA`` settings given above.
+
+The default payload offsets (0x200000 for RV64, 0x400000 for RV32) match
+``CONFIG_TEXT_BASE`` of the two defconfigs. The resulting
+``fw_payload.bin`` is written to the first partition instead of the SPL.
+
+Flashing
+--------
+
+Create a GPT partition table on the SD card with:
+
+1. a raw partition starting at 1 MiB holding ``spl/u-boot-spl.bin``, or
+   OpenSBI ``fw_payload.bin`` with the U-Boot payload
+2. a FAT partition holding ``u-boot.itb`` (SPL variant only), the kernel
+   image, the device tree and an ``extlinux/extlinux.conf`` for the standard
+   boot flow
+3. the root file system
+
+For example:
+
+.. code-block:: bash
+
+    sgdisk --clear \
+        --new=1:2048:4095 --change-name=1:spl \
+        --new=2:4096:69631 --typecode=2:0700 --change-name=2:boot \
+        --new=3:69632:0 --typecode=3:8300 --change-name=3:rootfs \
+        /dev/sdX
+    dd if=spl/u-boot-spl.bin of=/dev/sdX1
+    mkfs.vfat /dev/sdX2
+    mount /dev/sdX2 /mnt
+    cp u-boot.itb Image cv64a6-genesys2.dtb /mnt
+    mkdir -p /mnt/extlinux
+
+With the following ``/mnt/extlinux/extlinux.conf``::
+
+    label linux
+        kernel /Image
+        fdt /cv64a6-genesys2.dtb
+        append root=/dev/mmcblk0p3 rootwait console=ttyS0,115200
+
+Booting
+-------
+
+Connect to the Genesys 2 UART at 115200 baud and power on the board. The SPL
+loads ``u-boot.itb`` and runs OpenSBI, which does not print its banner
+unless ``CONFIG_SPL_OPENSBI_SCRATCH_OPTIONS`` is changed. U-Boot proper then
+runs the default boot command, ``bootflow scan``: standard boot finds
+``extlinux/extlinux.conf`` on the FAT partition and boots Linux::
+
+    U-Boot SPL 2026.10 (Dec 04 2026 - 11:05:19 +0100)
+    Trying to boot from MMC1
+
+
+    U-Boot 2026.10 (Dec 04 2026 - 11:05:19 +0100)
+
+    CPU:   openhwgroup,cv64a6
+    Model: OpenHW Group CVA6 cv64a6 on Digilent Genesys 2
+    DRAM:  1 GiB
+    Core:  17 devices, 13 uclasses, devicetree: separate
+    MMC:   spi@20000000:mmc@0: 0
+    Loading Environment from nowhere... OK
+    In:    serial@10000000
+    Out:   serial@10000000
+    Err:   serial@10000000
+    Net:   No ethernet found.
+    Hit any key to stop autoboot: 0
+    ** Booting bootflow 'mmc@0.bootdev.part_2' with extlinux
+    1:      linux
+    Retrieving file: /Image
+    ...
+    Starting kernel ...
+
+The kernel image is read over SPI, which takes some time during which
+nothing is printed.
diff --git a/doc/board/openhwgroup/index.rst b/doc/board/openhwgroup/index.rst
new file mode 100644
index 00000000000..fe70360e1df
--- /dev/null
+++ b/doc/board/openhwgroup/index.rst
@@ -0,0 +1,9 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+OpenHW Group
+============
+
+.. toctree::
+   :maxdepth: 2
+
+   cva6_genesys2
-- 
2.43.0

