Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3BC606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CFWyml38;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ez1F9ddx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B7C0810B6;
	Tue, 15 Dec 2026 14:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ugVCDdp-9FGy; Tue, 15 Dec 2026 14:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A781E810C3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797346485;
	b=TGlwb/xqpDfEwid9qsWeJJU4Mq7ZnUdhOfWwlz6/YPdOKAzq6HBX6Aiq2/IHs6sBu/QM
	 52x2fx8XYcM6RXdP69ZSNNA8w0hFMZUBj/Gl6SeXc4H3SmfVREwVtUcM3WSZYHwwh6eTj
	 BvAc8uhOAsHSbNjxuroPkmsDPIq99syqzKh4wlOkVDRaXwgZAhTT5xrsLhLvvSlCzcbr4
	 1M737UM3Q4RDPH6EufTTrRk1VUnqMb2cM889CPhr4bHEtRzkGhtNxoY1XKqGOGURkO+Qa
	 zUMZkGvftJX1MtW54zlGSAH5mv9q7riv6OUU9LKRklAkSRyK6PeR7/NPXTZaVVy10uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797346485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Cyp9qN6hy0zcgoY8x27m3MMTgCeMWBjVyzC0E92Be4g=;
	b=KmFUibML6JeGwMriIZgh1aGTk9GjJpNv1u7HT3n5oVoLsxqZ7c4VOhSaKVr3KBAD2M4x
	 5KonkNYVdCnCRu2SMkGta/jnDGoTRAFyXHxLDIR4rnjDvlOuaETdAlMdEuaNpf99Bl8dl
	 5j0RDWuvE+sir8y1hL2z5tLnFH1zpHI6zaavOehB0j99TR7o0hACrcgPZEWp/ptyte7Tn
	 x8FA/cdKLbbBMy6jRazQrEAjhrVNxrcAKKIyq6GgFw8MYWCdx310COM3MZpi50ajBDoNj
	 Jxv45KbqMT2nbiDqdspyV+1scQ8lYzGIKkT1/yZrr8VHIhyEipIp8mcrCPNZjK+uwFQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797346485;
	bh=Cyp9qN6hy0zcgoY8x27m3MMTgCeMWBjVyzC0E92Be4g=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CFWyml38HC+naZJoazQF0a6wP43JC/maqFImE+IwYc9i7T1rw+GGe5ILqZSvJXQ89
	 UWblj+YkK/8bMqR+XYMs3LavL4ORQlnRoc5Ky67Y344KKVcYst5SCkqnpmbzJJdcce
	 GNj5tzkPdiP2pWCyn7WdsHS1EOpM6hmVaGyUhat/yysOr1GWURgL7GPq2ntUAQtGe6
	 56tf2aDLvefJwYSePUUxneXMJx4fhpErZzU7V6W+igVQrslgisiMH7DnX8YWazJdyb
	 Zr0mZvaKzcIjTJettsEW1Sz8KrORlFbu6rFN66TEwMHHekPPdln4tZRd3GQZ/71n+r
	 hz8Ci1bE0sMTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A781E810C3;
	Tue, 15 Dec 2026 14:54:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EEBBB372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:54:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E051C405EC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:54:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D-tHJPh_CZgP for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 06BFF405E7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=ez1F9ddx
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 06BFF405E7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cyp9qN6hy0zcgoY8x27m3MMTgCeMWBjVyzC0E92Be4g=;
 b=ez1F9ddxXBREQFr/giMAy8q3tZjRlffK9jOdWNWKtEw8AQ2N7ZLadhkV/yuvMag+HrGafX2lUJGNGvhDwrfDY1fOxO/AQfoxhaVnJifoih4cANpgP4joLtvCEYJ59C4EytgUhxWBxiS96eUUVA8nk9e4YzN0+UYd7Q0LYTf7PFjbLjkdM6I+uaZ3kJD5s/FLL58748dvE8DWQs2eSHphjScGDrcTAKL1tIKlXKiwtZNDGuW3NaTeSqSEnmgB3xYC+OQxDiN7PfKU0BVTrNrWcj6O/1jbMNY1DuSLtkrIZxBBDyeLuUii/ruD+/EXhxpNd/FoESMXDvtk0HSfHcTLYQ==
Received: from DUZPR01CA0141.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::28) by PA1PR10MB9101.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:44f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Tue, 15 Dec
 2026 14:54:38 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:10:4bd:cafe::71) by DUZPR01CA0141.outlook.office365.com
 (2603:10a6:10:4bd::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:54:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:54:37 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:56:00 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:54:37 +0100
Message-ID: <f6cc4195-ac6e-46f1-88a6-d316da0cd8f6@foss.st.com>
Date: Tue, 15 Dec 2026 15:54:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: scmi: do not register clock without a name
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <u-boot@lists.u-boot-project.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>
References: <20261201-upstream_clk_scmi_update-v1-1-1958c7dba537@foss.st.com>
 <33b5e7dd-5afc-4432-a83c-29dc53f7cb8c@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <33b5e7dd-5afc-4432-a83c-29dc53f7cb8c@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|PA1PR10MB9101:EE_
X-MS-Office365-Filtering-Correlation-Id: 13c00e4e-907b-41e5-53c6-08df5abb574c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: tGDhLuGJpkIU2SKWrSdwU6xS+1amU5EX1UckBWED16/UyizlpIlYpUcO9sKV9cwspNZtoVLw56uK34s1b2bCh4dT8ho/qInYIJlcrSm1y4lxMPT6arDltuk2wchRfaiG7Vyk22/qMJlK7DeHjTzKxQM9+8llmc1/dYyKFHdCz6L8MeIUGcWWm4ubPV0MuyOeMDq6zG0PtH3PQotkB6aZlKN4mtvj3RT1284TLwY+4f/1egioobiNYwMrSsEDi6NOWBkz1qFTOGYhvDj11VDbvyKFZsUQZCYJ1HzszMnzGku2u6h8rhd9EUCe4Znk+8pMJgO2SsfpG6NflDZUjEexKZqB6syj6cvlU/sDYa28gb2ycBenj+sPdofwZg1OOPw0Vye0uES4Ypv58oSINr9V693z7aqfSK8exBfnjqDfLIqXOWb0E0XqIrUzFLPrHQhKeqPXYKqHOkTtdpFhsV4IMWSpoQ37nxg1sQYF/jgfhwoq+u9vPuoq8pPBHR87W+xSVDlkb+eD634CqNiWqBfa6n/4HERnEDpTe90pt59l+ik+Yt1Cz7dECwYVPP2IUFhxLUOwngAle9eEPYzMT/Utv8yjS0xILZM/9Y6dJAk11aJbL6MnwXnvC58Nfd0a3WPtdhkajHfg6kM11bF2+oPi4wrEl9EXKhn/OUjqBKdfr2xm++dPqFNBak2s502BdECmu+JzLd5FhgBPZ06sX4CVKg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZXx8BMIhdtdvP831mi/72VWqdrG6/bDQUWG6Fl/GHmzCdOGqcYnK9Ohc8/JDalRSd87DiJ0HCNn3Ft7RF3He65SUZH5gXj1nCj8Fx2uiorS2eYJKdTUQyU5r9IxAwSkN8Il+atSb+fca1mQkhcXt0Kaeq9edUahQE/6hC8NjI9/r2VH+xE6AnASPiI9ruk27j6KfInKP8Ucpw2ClSw3HEOfIpVL4OT0iU7kDfCge2L+v5VuiTJwKZymrYc78RHHPTf8McVha8viU2cNZoESYMGvhagLuW8+2sUhmJOuDWXCOyVvgsNvWGjcC45iQe9XQOVJ/+aRtVgSBKADFLhCBmYYW6G+s/ub6Nn8mjx9mc+IOizwwVzrUlqapeABX4bT6eKn6pc5c3Up1wpOs0x9vdzogqcC9ipgnvJ6svtqalncXdP+3nLvzF+rrnjOxjL0h
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:54:37.8728 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13c00e4e-907b-41e5-53c6-08df5abb574c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9101
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 19:02, Patrick DELAUNAY wrote:
> On 12/1/26 15:43, Patrice Chotard wrote:
>> From: Valentin Caron <valentin.caron@foss.st.com>
>>
>> Avoid to register SCMI clocks with an empty name. Empty name
>> signifies that this clock hasn't been exposed to u-boot.
> 
> minor "u-boot" => "U-Boot"
> 
> but in fact SCMI clocks are exposed to U-Boot and to Linux,
> 
> "signifies that this clock hasn't been exposed by SCMI."


Ok will update when merging 

Thanks
Patrice
> 
> 
>>
>> $> clk dump
>>  200000000      7000055         0        |-- ck_bus_bsec
>>  0              7000056         0        |--
>>  200000000      7000057         0        |-- ck_icn_p_etr
>>
>> $> clk dump
>>  200000000      7000055         0        |-- ck_bus_bsec
>>  200000000      7000057         0        |-- ck_icn_p_etr
>>
>> Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>  drivers/clk/clk_scmi.c | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/drivers/clk/clk_scmi.c b/drivers/clk/clk_scmi.c
>> index 12c7b1e8254..5fe05f2690a 100644
>> --- a/drivers/clk/clk_scmi.c
>> +++ b/drivers/clk/clk_scmi.c
>> @@ -111,6 +111,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
>>  		if (ret)
>>  			return ret;
>>  
>> +		/* Do not register clk with empty name */
>> +		if (!out.clock_name[0])
>> +			return -ECANCELED;
>> +
>>  		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
>>  		*attr = out.attributes;
>>  	} else {
>> @@ -128,6 +132,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
>>  		if (ret)
>>  			return ret;
>>  
>> +		/* Do not register clk with empty name */
>> +		if (!out.clock_name[0])
>> +			return -ECANCELED;
>> +
>>  		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
>>  		*attr = out.attributes;
>>  	}
>>
>> ---
>> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
>> change-id: 20261201-upstream_clk_scmi_update-4e28dd2235ff
>>
>> Best regards,
>> --  
>> Patrice Chotard <patrice.chotard@foss.st.com>
>>
> 
> Alignment of U-Boot behavior with Linux in scmi_clock_info_get()
> (as Linux cann't register clock wihtout name).
> 
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick

