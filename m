Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1FB606A32F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dgGN3TrX;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fM9c4e7o
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE0E2410F3;
	Thu, 17 Dec 2026 17:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J9O9CJCnWsDU; Thu, 17 Dec 2026 17:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0AC8140B3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529158;
	b=teGJdJEv4nCxYjzVKw0JWVucDGaq5rv5/s2Oltp2B2Qxo2tVLWydH7P4AyByRw26NGye
	 lU2XD3DPzED3PZiWfivpzHqIdlsj175ZSHTTnqsZ95t0bB0HtLX0mozSa0uAAPciIFrTz
	 p+IFR+4eoetINRQl2rsUq+wZDmdNg2vqbbypNCmDz93dn39cjsWlKwt4wCfyEORQ6mbnG
	 xUJch8tTivfQxd/7yvHR0WYkxgirc4VziZFfY3Hg5al/TGPUVEgWknJtxQgJk3cLPpMna
	 6ZOGSnHL/tpMlggxJenwKlNoV+z4/h/lRyRIoBENj80HT6KP6W1v+7FA9zd9uEB2syw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529158;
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
	bh=Ab0DFQ6uq1pmyAVZnN3S16TKeFDLhEz45+Z4FEjCIIM=;
	b=J7eAaEO8ZZ/ViW8JFkKIoO51nia2yEUtX7vfbPmmC+mtQbOXqIwyT/lcZ3aK2EVtPacY
	 840rU+g5TRUUhVgvG1ZgAdg1B6aPURsL59wJo7mjWEjAKJZmx9jLA/AeXVuW9W7X7qblD
	 LGExV3+1x+Q5/FDpXZtpM2v0i8GFlfXZQNTxJT4/sJXrxeBYfHpgsWFQEp8aII+sQSoI/
	 CK+Rw1yKi3eLtYv1cuy/gXSWR27er8fKn7V/BIygMxtrYG7mtCwQKYVGrhdeXAdQe+tKi
	 JTAbHKnXgfiaalyghJnhNWHwtHOURhwvdGMY9dIPkLGH3nnnClz6dRNkTtsxP3w1Xzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fM9c4e7o;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529158;
	bh=Ab0DFQ6uq1pmyAVZnN3S16TKeFDLhEz45+Z4FEjCIIM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dgGN3TrXsgTUI+n51nqw9E0ZNfnR3PIDfhSRvhl+zBuFBMDUtPEF0r1QsONCfb86H
	 HX8kWKHhiWuvFj08f/qCt8lgr+JMbGL5c0nD7uiYHlUrqvWBn0FpBAyEmzB2DcBUgv
	 A5C/RK0QVHUhiQ3OeV1tViqyZ5WqGD35TVCzkWc+EaU2EoY6wT07UwAGBrw4/nh1ra
	 mgB9Mh9VvNpfRk6Jx14+IfCXNbCWBKQqzGHqdjUrmnnDCWQZCnr9f8AdX0BvKyj/LM
	 Ic0SH7Qbu2rOST70u2B/k8DvSQx9o49InDeR5LXE+YGf26BzNp0mFMI0LPbzdjwOfR
	 J6gWrN75BEmzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0AC8140B3C;
	Thu, 17 Dec 2026 17:39:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EEDA5D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:39:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D46A740B3C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:39:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yHonAhAA2Wfh for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:39:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99D1F410DF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=fM9c4e7o
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 99D1F410DF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ab0DFQ6uq1pmyAVZnN3S16TKeFDLhEz45+Z4FEjCIIM=;
 b=fM9c4e7o59polXoWsHLbIMI4dv6pdJg9AjaIcmCNE/6Oek7qpvDbc/P410GniUMl3eAo8FamY/5vnvcyq/HZdaRgvWpCLNgpGuy0BPLwuiI+qOYrM7n4UsLNTaqGOc+vnHGBHwbddNJmaWkxW2MYRce0y1RrInDDURRyBrj1yHk9VtJVYl3XFtp1+WIvluvH+2/jVnJEDqxg9dZS3Jjo5PE1xQJIm/qdCW4rGaOEbm5eNTJOcU8DbYyiREebdmTnyf4PD5XYhZtxKr063oM8cNXu3+pphx7SScZy93DVQ6N8iyd0U/L75SVLB17FuMzt8Y3DceJhz2RmAcKTUBADog==
Received: from PA7P264CA0295.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:370::16)
 by DB8PR10MB3579.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:13a::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 17:39:09 +0000
Received: from MAD0EPF000008B0.eurprd04.prod.outlook.com
 (2603:10a6:102:370:cafe::87) by PA7P264CA0295.outlook.office365.com
 (2603:10a6:102:370::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:39:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008B0.mail.protection.outlook.com (10.167.241.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:39:09 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:40:32 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:39:07 +0100
Message-ID: <e389c2f5-2e2f-424e-865a-e4efaaaad69e@foss.st.com>
Date: Thu, 17 Dec 2026 18:39:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] arm: dts: stm32: Update partitions in flash0 and nand
 for stm32mp157c-ev1-u-boot
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Kamil Lulko <kamil.lulko@gmail.com>, "Dillon
 Min" <dillon.minfei@gmail.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20261217-ostub-1906-v1-0-5604f12c9584@foss.st.com>
 <20261217-ostub-1906-v1-1-5604f12c9584@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-ostub-1906-v1-1-5604f12c9584@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B0:EE_|DB8PR10MB3579:EE_
X-MS-Office365-Filtering-Correlation-Id: 7aab02ca-b710-4ea9-c8a4-08df5c64a7e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8ePhpdSbQ0Ytiy33r4EWrZS11MO8ZgvLYGokHrcpRZW2iEvQZv5AOSuDu2B7JSI3IPGwIOgRkaZssvQODvD+GYmej2R3B18ggwAtW3j9tsHpqYzSokZprjPDeJncYVD3Y+jXK8w1fD55HdGIeGAiFYPSJW4Szx0gr8nJ6BvnDBI4SN9HVKxvOp6NFhhoVQjFNzcFfZ4RquxZzYPMzHB4leGPd0JLshHr3JPh84Ov6ZYhJ3KzdduY9NI34d7KUPz3ZBmLGU/kZAqVR47iZ8NcnzlJWN22zeCAUW6VBLmIEVp7lDt84bM+F859se75JvhNL/tYGjuSMiNA92x6iiXMBcZJ9hY0hcqKEsxmQWHpPSRivJd1rGeT80zXOBUqMUtVre9ugkf4aTC6XrNvCGpY5u7Soo1/xHTdY0kdU8DoGqOWujjWZuu69NFgfsWgVoj3uKsiRkiyP6a7Sp0Xw/Ac5q5Iy6HdL2UH3vZlDKMIoqyxVzd6DwwjNTsEoDIFKGrY3FjwDTp8PDn4bG7+tu5ACDJ4Y2ewuqkqPDLDGVJ0vTovCFjCZtZZdThaurrDoFpFsAeQrjCF6NPyZDt5I9cGbkDO/ezZIw5OrxZHW9JjzZNqv748OIbaNFWlxtubbYQYY8mozAVF8YlbMhuxSQGKN0dI2st0hqq/P0oOxmIZ+qPRt0EAhxRHHzlHpZR/jNYW3MKr02Pkx38Rx6sjVw32vA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aJ5++gYH0VuWFB74e+Z5pa3aI7oqOsJ1gC27G1KUptsf3zQNy+25Tf1IPbpdceoOBod+RKG1ccG0N93mJjk+njJmNvbE9BNZS52xnmG2idJsLrkssMbogP4lOPSW9PtRRJDieZRO3V7uo03Eawg8o3TPiQPggOqpOWfgA0DgY6M+sHOHQSeyoza9VhwQY2JlKvP6yanoRtIXwqUGKBJdTt6e9TOIC/znBUh7PnMr/XhORV76oj3doz/73ui4/v/1/6N1p7dEzSFXH19PR0J0axVtaFmWa/K0OQWLgBLx6bW5f0JZwSfrsByfQIxsN+8XMZeqJbwq6z5S6JUYrcQPBJTx4Zy3PtJGSdLf/NemGWksIMf0WZFjTxKx5iJCQHDNAOdnN/MsKZ7ttsg+aEJlm7dFic9mDJoj0XKY/FNKAUZdrS9svCPDZIJP+MOQ8Par
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:39:09.1249 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7aab02ca-b710-4ea9-c8a4-08df5c64a7e4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B0.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3579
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/17/26 13:45, Patrice Chotard wrote:
> Update flash0 and nand partitions to support FWU by adding
> metadata1/metadata2 and fip-a/fip-b partitions.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  arch/arm/dts/stm32mp157c-ev1-u-boot.dtsi | 54 +++++++++++++++++++++++++-------
>  1 file changed, 43 insertions(+), 11 deletions(-)
> 

[...]

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


