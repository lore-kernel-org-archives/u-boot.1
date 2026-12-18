Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F9D606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=019/rH21;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=iiid/BSB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A1C761010;
	Fri, 18 Dec 2026 21:13:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cIYGyhyv5x2o; Fri, 18 Dec 2026 21:13:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D46A60679
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797628416;
	b=h3pnp4N2OjHcvX8I1oyiKqBCfGDh/z59xWBPGx+16tejsj0Z3+C036jZTXRE7KVRjQMY
	 676QLGNlsbxLm7de14HwhbvCfx4ttLY2y+TQXgXXqZIVs/rAy94vvXkCCHo0fPSVV76WW
	 sjaCCg74kXrgmgiDRJiEKLh1ArM5/Or2GzcVP6KmltXYmX9x19k1enXjROQhUUtyMZ/7f
	 zYf5VIbuW5aDYi+1273SRkheTeo18BgfHdEHg4sp2GTe7VM90zkDCj2EfHjCBdYW0KFwj
	 BrAg6oApzvNkqhMJzU9M7WwrQMRuQVNRkiQGpoX5n1eVTxAm54/YyotIiv+dmP6PjFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797628416;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=TdcEWhoK0LxToh6qw+BnIDcMPQ4s8OWgpgV5iS+ljj4=;
	b=WS5vduSUnUuHFodV57tWpD+ycOH6JJMJdyV74UM4EV1lfRrOg9ByxNP+XSrUxKE6Xh7w
	 Z1HUVipRS6WaEpLLakG7BqkBfjzuNI66oavkGNymI83pVrf+HKRhFBQnZYC2uD/sJFe0P
	 GzbkqBuVmQKrF8lyALeObLLuCY+4/3nHqKgf7PBtXIRCjbEOitX8F1a1gkWrta/EfAigZ
	 S0IBUfM2RCka48dPHVFVD4gdGYset+fSWp4YBN/CymLy0N+EmXeaPsNJc9o02+w70kIuw
	 /XVwu2jCHN8nieuLItnWieqN/ZaKysiHgMvB2cjyPWgAY4zVd1JFPfnj95+xeDVot/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="iiid/BSB";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797628416;
	bh=TdcEWhoK0LxToh6qw+BnIDcMPQ4s8OWgpgV5iS+ljj4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=019/rH21MKP6xbhGMj5/yOhaBFhHO3Lw5nnO6eRprrTzZIofgny3872+UQLRkJcpB
	 ExUe1fYYN89M0b4cA8huP0DsvWTpooF0VKjO+4GgZlZt5ry264MlLCao6sAmwVCx5x
	 5Sdule6wPKXmGyDvv/RoU+ytgc1R0226lJeN4+oPYz4dlZ4CzBO/gv8MGa52iVfWQc
	 l2R8WcrbGSSMMtpnT+tndFpOgzTsayUAohvWVngGi11bzStBl/ndm8t31mypIVU86d
	 1MST1GYa3Bot/o6KCDESEMDei1hG8Rs1adQCceN7FZzWdprDJS9a+PddmbdVGtyjJo
	 3cjMBLiBSb3sQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D46A60679;
	Fri, 18 Dec 2026 21:13:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE599F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:13:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D005760679
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:13:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FkEY1R89M2jv for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:13:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F28176066B
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c007::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c007::2;
 helo=mw6pr02cu001.outbound.protection.outlook.com;
 envelope-from=tanmay.kathpalia@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=iiid/BSB
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c007::2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F28176066B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TdcEWhoK0LxToh6qw+BnIDcMPQ4s8OWgpgV5iS+ljj4=;
 b=iiid/BSBLSHsarnQTNNNlTrlu4ePw5NwRA+ona3sEffLNesyE8O5K1NjuDOzteTfsaiDAZqYTWu8Djzw8bLdehGPyKSm6FgGelzGuPGRnswsbxtjmzk2N6Wl95vzK6wLSqienGyQiEruJRfNrYXSoxmxo97stXueZKcs56/PcYomcOsX+oEBkdQuqb7xb+9FDcocyacI2BAh7TZJbuFUvUg7RrVb3bnGt5sIq/rONgNpnx/QOhGN1/l2rak4ngR5S6+1BJCho2jESkWa2zQkpefTv0WcjwrFbaOal5ByBIrvXlC0IyU1w6UTE4SYMeL4bRl8t0DodMkPwjbigEckxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by BN9PR03MB6090.namprd03.prod.outlook.com (2603:10b6:408:11b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 21:13:25 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:13:24 +0000
Message-ID: <aa634d4b-a5be-45c1-aa3d-b4aaaf8208e9@altera.com>
Date: Sat, 19 Dec 2026 02:43:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: core: disable UHS for forced non-UHS speed modes
To: Zixian Zeng <sycamoremoon376@gmail.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Aswath Govindraju <a-govindraju@ti.com>, u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>,
 Eric Chung <eric.chung@riscstar.com>
References: <20261217-mmc-uhs-user-speed-v1-1-7733999ddc9f@gmail.com>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <20261217-mmc-uhs-user-speed-v1-1-7733999ddc9f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0123.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b2::6) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|BN9PR03MB6090:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a58aab4-2a06-45f8-aeaa-08df5d4bc077
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|55112099003|10067099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|11063799006|6133799003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: Ia0QeUXigXtDb6mpJMtloLurwag+A/ShENZFnBFY3ut/dgejSQVADLwjuLKc8UayIMT4lmLNqrw5UioSnGBwFI+GpuetZabzvx/FGJagp/rGvwLxn2MJKgcTQ9baoyU+sE+zlmTeAj9h2u220jJDYHrby58mGKISNJMX0gb0FZBLcxPDfbqZxs0YusRHg831afdjrCBr5dimjAhxNUTusy4x5V8fM+DVpgQb0Be6KtGlSmAm+bbzrmSZmZRMVpnjkSaOpw1HooTP8zh/SHR0U7qt5YlpwWx6ezNlD7eMo+pGN7IGaAvPqPuZ9twEjMXSR+0NJ5DwblUK7I+3VuDDbmtJYTdgkZK0L8cRyr7cG9yuGWK/HjM6wcRfqwnLG0LDmz3KkD57ORQ4mEiHqsXsifhrg+oZrn5acQ8E5CbZA6qGS9M/JicCYtVtsCDL4+6++5dMx137KvKy2KeXtZTFUI0RYMKkJDnjSDYupTxUZcnh7N8a2BobSaz4kTjVQvabjtc3twJsN5tgm0LvERA64e/h0NER+gtR1x5x84El8ecjHsuH4e3yT/6DPG8GoSjmZLWuXLBLH51BYCMqyvJFk/c1ivSYKDdJmBdGNlYESnXdseiV289Y3pBRcsD2rrHlKW+zncVUyfwij+uCrA7KOjG3bNZIuyFv5QaXw0UhNcA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR03MB6208.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(11063799006)(6133799003)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VkxtVnVkM1N6ZnJoS2s4VitBTFFrMjdYVkI0dlA1dEc5UE5wSkdSU0NMZ05m?=
 =?utf-8?B?L2NTcU9wY3o5UDVSQ3ZVT0psbG4zM3JVcnR6aUkvNG5oL0FzdjJycGRqQXQx?=
 =?utf-8?B?bWx4d3FpTXFFQmhnUm01R3VQak05WUdMVVl5MlIzZ2Y2a0d4NHdRaHJGRStj?=
 =?utf-8?B?TTdWcThzNTBPUWhQcllLWHVIdjBXeGphMUUrTkZrOTdmVi81L1VEcmZmSU1T?=
 =?utf-8?B?cWVTRnk0T1Ayd016ai95aWlRaTU1T2Z1ZFZHRTB4T0dlcjhkV3RqeWRWb1Nn?=
 =?utf-8?B?aTFONWduL0FlaFpzbmI1Mm4vTEFXUGRQTGljZFdQWFVWZGJUbEFBSEZBVTUw?=
 =?utf-8?B?RGp1UlBhOCtxcjZPQ2FEOXYzOWJDK1hvdGhCYW5OY3lCakVJTGVhSndNRGtB?=
 =?utf-8?B?dnE5WjhvSnhTV3VYS1VaL3Q2MGNqcFhYTC91aVlQSmt5USt4VnhoWTFpMVVu?=
 =?utf-8?B?Z2tEN3dFUUdLRW40LzFMMVFWN2hMQ0p1aHF1U2ZkSVNGa1c1UFFFeHV3aFdX?=
 =?utf-8?B?UWdscUZsOVhDL1B2bDVYdis2Tm55ZUU3aXEya3hGa2pST1BVeUlDeGZjblpO?=
 =?utf-8?B?ZnNkTGlxMHRhbi9LY3lpYmdDNTU0MEhlZ0lKQU9KRklmVmt5dy91UGtsYUtz?=
 =?utf-8?B?NnQwSG11TTRHTDlxREZQbU1sb0hFdDFtb3ZpRks5ZGFVQnYzWnlTdXcwaGdn?=
 =?utf-8?B?V0c3M2FleHZSOFJQMG03b1lPUVB1RlRSQ0RsbVMreHplM0pyYStyRno1SEhY?=
 =?utf-8?B?bm1TMFBmYlREalkzKzdGS2tHU29Ibm13cW1pOHRQOWRJQ21uR0M0UzVPdnVh?=
 =?utf-8?B?MW5DRzZtb2F2Tjl4ZlphalhqVmVCenRwdXd4S0tPeElrc29JeXlwSC9wdkVP?=
 =?utf-8?B?YnBrbnp2czBUZit4YmVFdG41NS9Kd0x1UlhQUWorRFRKdXF0QTNIZEI3elhL?=
 =?utf-8?B?aXIyYzBabUFpK1Ywc0N4VEpOV0M1TEFqY1RuekgxVWhONHI3WE5weHR5eFdP?=
 =?utf-8?B?THhVS0puM0hjZkpPeWwrOU5GWXBodjNPelhaOEdFdjQ5dHlnRkFTeXFXMTla?=
 =?utf-8?B?KzZ0UGlkZ1QzVkp0UEhmSDBUMTNpNThybTErSFkrQ2dRdzM4SkFqR0QrMDJL?=
 =?utf-8?B?VzRlSnBjY3U5ZUI0SWk5ODhkZmhwb2wyZzBZT3h1UGM0b0RRVlcrNHBoOERM?=
 =?utf-8?B?UXpQQ1ZzSWNiNmdvc1RSdnJyQWxkUXJzOTFCNExkdXpzYXJwMU92SXMvNi9Y?=
 =?utf-8?B?RXBTOVJ5ODVNdENzMjdGL0UrZjA4TFJLUnhVeFZaaEI3bEl4ejR1RzkyeDUz?=
 =?utf-8?B?UTdKWU9ERjJvTU5EUFVHTVJKbWZZanlYVmN1ZzBlZkpOcXpDRy9qTEJsK2NH?=
 =?utf-8?B?U0dCTjFNVjZuOUU5VWsxWm5lQytLUE04VTN0YWJGeUNHY2xheTRPQWRzWDJF?=
 =?utf-8?B?NE5IMEpweE1yazYzVEgycU5LTCtHYkNzb3Z1V08ydEN1NmdhVURNUzA5azJS?=
 =?utf-8?B?c20wTkQvMndkUnc0VC9MWE9RN01JMnRWQXo2Q2ptQkN0NUxsM3ZXdTg5K0NJ?=
 =?utf-8?B?TFVYTDJBbHMrdTFpRUVqQVdHckhpa0lja2NacUU1ZDVGQlUxTXA1aVBFbzRQ?=
 =?utf-8?B?OHg1SHBUNmZBaVJLK2lFbHlyeWZUa0ZYRHV4cnNSVTRGNVlZUDRLN2ttN3l0?=
 =?utf-8?B?cXo0RGtEL0pycVpjYU02bE45ZVI3V051OE94SE1qWmZOdEh5ekE0OXlQdSty?=
 =?utf-8?B?VkppVWZNM0RRMVNpUE1mcjRWSStBMTZyQWNjamRwcDlnRE9rME5WYWtaUUJU?=
 =?utf-8?B?NFhjVjNsYVM4d1VtaTQxUGx0dlBFTTR3ZVZ1a3N4Mkk5c2FzdkhLa1VwMUpU?=
 =?utf-8?B?L2hPWS9HQkhEOTZxRVc0YzVCZXpFZWU5Z0NBSGl4UjRhMTgveWRJbTl2cEJG?=
 =?utf-8?B?MG1PNlM4R0N5aFVXa3d3NCtDTWhXZGROSVNrd3VqMG1QZ3UyNVU0b2RIYlg4?=
 =?utf-8?B?bno1Tmh5d3A3VFNjMkFZMjZsODZVK1lsaGhPcTVGSFpRQ1pLeWgzbUV2aXVL?=
 =?utf-8?B?MitOMnBQRnl1VmsyZ01rOVpxNU9JSkJOcHh2TnpLVkN6QkxqS242STJZV2tn?=
 =?utf-8?B?alk3eHBrZno0c251aXFlbzNMZ2VGb0VsN0hSQVhBekV2clJkbFRXb0VMYW1v?=
 =?utf-8?B?VlF5YVgzVjY4MHdiaUhjN3lJdUJpYUhDMUprUmpLOFh3VENDbVZCV2lGUlBR?=
 =?utf-8?B?dUJKeXBEcDVkS1N3MzlhMUhUV09vcFRTT3crRTNudTZwdXZOM1dSRzBuampZ?=
 =?utf-8?B?OStXZGdHVjFZdS83azJMenJwTXRoVXFtZE8zLzlESDFoNmt2SWg1SytENE9n?=
 =?utf-8?Q?EatWNLGN9XbIOHO4=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a58aab4-2a06-45f8-aeaa-08df5d4bc077
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:13:24.7458 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JVqJtjWpbKabDwkh2A7JKKf9ldVzKQMawG8mUqIP8L4oNPlNzvRZ+eQLrpfqacs8bMAX1KQQXqnDhuGSnZ2mibQSr5jzku8KGR1VLr/qvME=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6090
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zixian,

On 17-12-2026 20:55, Zixian Zeng wrote:
> When CONFIG_MMC_SPEED_MODE_SET is enabled, mmc_start_init() filters
> mmc->host_caps to the user-selected speed mode. However,
> mmc_get_op_cond() still checks mmc->cfg->host_caps when deciding whether
> to enable UHS, so it may issue CMD11 and switch the card and host to 1.8V
> even when the user selected a non-UHS mode.
>
> Disable UHS negotiation when user_speed_mode is set to a non-UHS mode.
> Keep the cfg->host_caps check when no user mode is selected so boards
> calling mmc_get_op_cond() directly before mmc_start_init() retain their
> existing behavior.
>
> Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> ---
> This patch fixes UHS initialization when a non-UHS speed mode is forced
> through CONFIG_MMC_SPEED_MODE_SET.
>
> When a non-UHS mode is selected, mmc_start_init() filters
> mmc->host_caps accordingly, but mmc_get_op_cond() still uses
> mmc->cfg->host_caps to decide whether to request 1.8V signaling. As a
> result, CMD11 can be issued and the card switched to 1.8V even though
> the requested mode expects 3.3V signaling.
>
> This issue was observed while debugging UHS mode selection on a Banana
> Pi F3 (K1) board: forcing SD HS still triggered 1.8V signaling, which
> made the mode selection fail. The fix disables UHS negotiation only when
> user_speed_mode explicitly selects a non-UHS mode, preserving the
> existing behavior for boards that call mmc_get_op_cond() directly
> without mmc_start_init().
> ---
>   drivers/mmc/mmc.c | 5 +++++
>   1 file changed, 5 insertions(+)
>
> diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
> index f9110c365fb..dfb8dc3d093 100644
> --- a/drivers/mmc/mmc.c
> +++ b/drivers/mmc/mmc.c
> @@ -2976,6 +2976,11 @@ int mmc_get_op_cond(struct mmc *mmc, bool quiet)
>   	if (mmc->has_init)
>   		return 0;
>   
> +	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET) &&
> +	    mmc->user_speed_mode != MMC_MODES_END &&
> +	    !supports_uhs(MMC_CAP(mmc->user_speed_mode)))
> +		uhs_en = false;
> +
>   	err = mmc_power_init(mmc);
>   	if (err)
>   		return err;
>

Looks correct. One thought: mmc_start_init() already decides the allowed
modes on mmc->host_caps, so this repeats that logic. Moving the host_caps
setup into mmc_get_op_cond() and using supports_uhs(mmc->host_caps)
would be cleaner. Also, I am fine with the version as it is.

Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>

