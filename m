Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846EE606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gLlpd5v3;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bTn6jiPN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 264F0409CC;
	Wed,  9 Dec 2026 16:42:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hL5jd26t17rp; Wed,  9 Dec 2026 16:42:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 20A0F4057B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834549;
	b=f8ix6l6kFlrQ9PJjUXZgBvL2bd5BcD5OTlpC+5nz9GKEnAiZy0ssSTnqryZFlkLaqX3+
	 TtBAGADNAhiXOKwbVqYAfEEFrK7OXRB68Kbg5YXz/QjLynaG564zogvvDVjI7Kym0NJqV
	 gkuBUXRUVTftlMokbvrzAtE7KUtjQY8n4VaydmSQ/ZKWi1OFihFpQzZyHs6I081ANxQnG
	 oPAtROTQRm79mdr6boqddFQyd/MEnCQWsiOt4heU3GagIyHeJEdYr1aj0ouNfepKYp5gQ
	 zXhLsA0CpxhPp23BygDqKtbLz+ma3m/hBZ2myLsbyCoz3kRgHsNfnSAkarwfQWpUwWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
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
	bh=72YBvCIXyUqB67if3ehYK3AGxaI1kRhXNQTPOPP7cg4=;
	b=Zr3pOzyk5IFvZoLSphHGar7/XgfJ1iVNWIjPH4x7kFUn7RI6bTmWGkF/42qogUeh/+jD
	 FgYqJJBpRP2zmp+lgX6WJiNRAsbB0+T7kWKlDL8dayiMgisU+etyXNsEp4fND9LRg4JpQ
	 PfqbrBJML5BsrUKGj7c9M7ippTax9raCVijWOAatUlOvp7YNM4vl3G2ucQFPewtxcTfES
	 i1fU0pDlbMMuOEJbUqkBlBCzB8iQuaPmJphe1J06TxfYPRa4va9/pekn82RDzfu0v6O9l
	 AZZwvJezK4+u0ogLa08eS4PQ75B468MSDqi5wsj6A65ERv5zd3SpuG/5kosJTJptq5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796834549;
	bh=72YBvCIXyUqB67if3ehYK3AGxaI1kRhXNQTPOPP7cg4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gLlpd5v3Mlreq88CZfQUwN0xCI4GD0XjTFcbtkQBM+yDUWs0CqkfA5Z8WSfM3s+De
	 0+7xP1+nbpaL7fTtDaxrguWZFKSs9dXKNr2qxtJQPTe55OFbTPdj4T4Tv4BFceMQff
	 IFfdrnu+7O0iibl6e2wToPJeIjIR6fEXq2WFrO/3wLaFHO19zTbDHHcdXpIMIJgoR/
	 TYheDnok3guRe+h3nQAlrZv+z80uqwUKqP3S0LZsV1FmIJRNw86xcRSqmAI4s2wTW/
	 ruW1rnQee4aR+TKzBOxttndJl6HAiHGe8L2SSMxnPcb8Wu+t+ZYfofvn7xbUCsyLkt
	 gCyw9JVFEQjNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20A0F4057B;
	Wed,  9 Dec 2026 16:42:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6614D4DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:42:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 580DD400B8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:42:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N8cUHHuFr3tq for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:42:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2371740048
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=bTn6jiPN
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2371740048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=72YBvCIXyUqB67if3ehYK3AGxaI1kRhXNQTPOPP7cg4=;
 b=bTn6jiPNSTFt22OmjwvRCBeGVkTQz58YRcK8MOtDpD/6j0zPVVrRRBDhUyUdZZjKj4QU0AcjzHisJyTA7LQaIx6ULssRcf6S9cKvpi/7VoVe0tDfLmiUTrgl9Ewqzw+rQfLrEmyRH3DMvDd5HWio1WtZtTu198BhmjAau8A4tw/HWHuHKyZu4+BcEDAhYHdCWQajk9n6wTeLdhqLnsQNj13bL9EwnV0CBQKdidIHasBvPTB4GiBKiQlOb1Be9G1eoYpo1mY5MKhsRs/t0KWTYpA3irMdMpvAG0hgC9zumnzlKsIJUyqDHLFIGRnz4NZOSQJ6yrJpQg9810REf82s8g==
Received: from DU7P194CA0029.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:553::22)
 by PA1PR10MB8731.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:443::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:42:20 +0000
Received: from DB1PEPF000509F5.eurprd02.prod.outlook.com
 (2603:10a6:10:553:cafe::98) by DU7P194CA0029.outlook.office365.com
 (2603:10a6:10:553::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:42:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F5.mail.protection.outlook.com (10.167.242.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:42:20 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:43:42 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:42:18 +0100
Message-ID: <7f905c8b-e1e3-41f1-987f-9bc8307bed4e@foss.st.com>
Date: Wed, 9 Dec 2026 17:42:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fastboot: improve the oem format command
To: Guillaume La Roque <glaroque@baylibre.com>
CC: <u-boot@lists.u-boot-project.org>, Mattijs Korpershoek
 <mkorpershoek@kernel.org>, Tom Rini <trini@konsulko.com>, Carlo Caione
 <ccaione@baylibre.com>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 "Patrick Delaunay" <patrick.delaunay@foss.st.com>
References: <20261201-upstream_fastboot_update-v1-1-8d5d17f7100d@foss.st.com>
 <179630562188.1227555.2747453212244905363.b4-review@b4>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <179630562188.1227555.2747453212244905363.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F5:EE_|PA1PR10MB8731:EE_
X-MS-Office365-Filtering-Correlation-Id: 368d7e68-0775-42ef-d7a6-08df561364a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|22082099003|18002099003|56012099006|261026121527099003|10067099003|261102123227099003|261021121427099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: hwXeDQHI+AvnTbR+ttk4lWncCKpsRtruP178iLbkx1cW5c7xOzdykKFUHl3Xe8XxsjgP7wOst47TNeRIGBlP5st+VvOhFyUPrc1woC3SxcM/cn1UskUp+Djawh2ZFheAXZYJt+suKsjXwiIVxQ8jkxFbYYpKDHT2lOumhlmCqXtYfux4hs/TdCJxKD+xeB/rQVNhj2bnYVevcBRaGOd3s354sZ3oS8ghlplnYX1IK5Om00wWn6Iy5f61V+pfM9nO1ILO1VFJotuwRSGkBKz+biE/ZzLtlww4l6ofh4dHSwkkF8F4H0v83FfEyOzb3odQN1om5k3TgOtutDT6HK5f06gxDsB76MgczBR2fixv+y81+YFqz0D3C+9Y9vi/eqzgopfGpLtuHumjNv9liPdITeer+vrehQ4yFurx1RKl1HVIq971HRlbjkdfUolbr21GyFFSxQyv7HsR9kq5sD0RuXz+ZRq3TTR9+9fJcvCDgFZBj+UuErRncjmwrQEF76xPPf8sk01EyPeGMZCNzeVu0Ys21n8vZrzF0BLvMPgcLsfFQIozunJGNWydRWvceWc/G28H7uobKSZ0cyJL+vZ59SCNAILnQv5gilrDhWf4M/qhzeaSwvtKM5bI/lnrz0aoJK0qzbBDlyU7aRYn+jNEv/DuirlTPsprEnD4bby6SPmDunBoC7jmPHNAOeCDA9w+XtEbti+BD3T1AOmbVCfs7w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(56012099006)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b/j8y9/L6d8xVp0WPHSJx9AKxoxsVTrOVPe/YbI5i84ogpTQID/Wuc5O1PM2+r78WHeX4jbUZDiyEOmmqeVUSOH5BaORZe294I7p4x2MsBr1WABbZfd4EXqnpy5ZTDKm6MATzB07n8SYM53RVSw5Yt+zsWNRKXCDrml1TCdB6LauTJjAP/hDatFdESPSx1RtG86tPZ3RQDqLh8yWra98ub4JOaEt8Dgkc1xYVwk9Ih0XksxqHaCZTVlMlUs9GRnl2KxOqARbn2TEf4PEfZ65sjPeAPn6fy32Tm+pMQ1uLurLBkq25k3WTHql4ysPKWh/DO9P/jyqzl+Qs8yr4Z0pSWgqxHPktCb4ZjMz6AV9mdQf0+xnvJUN7kvOTiIKoy/0hFBSaZAPUZ1jyzk+jCeLqm0R+xU0xI8LH5v5KIn4a0XW89OpN1TWK/J77FeCAFqf
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:42:20.1675 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 368d7e68-0775-42ef-d7a6-08df561364a5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8731
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 14:47, Guillaume La Roque wrote:
> On Tue, 01 Dec 2026 17:44:31 +0100, Patrice Chotard <patrice.chotard@foss.st.com> wrote:
>> Display the executed command 'gpt write' with the parameter (content of
>> variables 'partitions') on the U-Boot console to provide
>> information to user as it is done on other fastboot command
>> (oem_partconf and oem_bootbus) and on command errors, provide an error
>> message to fastboot tools.
>>
>> With the patch for example the trace for successful oem format command is
>>
>> [...]
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> 

Applied to u-boot-stm32/next

Thanks
Patrice
