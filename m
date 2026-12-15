Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D95606A327
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dEq0AglH;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=PgNoaiWz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0789740AAD;
	Tue, 15 Dec 2026 14:11:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VoQo3Wv07AnE; Tue, 15 Dec 2026 14:11:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 53FA240ADE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797343885;
	b=U09hSSTupuA5y4f7tYHvnApp4ANwg2MbQHK11Le5K1PoBUy69GYK22kUUXlEU5SPLzEU
	 aSqQvCE6NeXcF1dKIL3mw2D8Dd6g9thDejnjqGF0lhua9iEEbUm0XVWVnh/9fIU8pByXj
	 wQTSyqJiWfdZWS42r0jN0+noK/91C7FfUb3joq0O2PnAEbF/aPn69tAvz++lC6PVqDFGj
	 NLE+58sKmqbuE51xzrqKrZSH/VXrRxuJKFD3tU9GGhi7esjEsKvBwjoQOysDvY1U2OQBf
	 tytK49/FLkHS3h1i7IoxbDziIf4rijK9FfiwZmKCYZPjRDqnljwOorSYrcMs+1PCdQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797343885;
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
	bh=mFQbg9m7vGiMHR5QAzW5VPfV+IaxFTC0BAEIWqgkmDo=;
	b=Gbx1/EKevc8DHDIDyI7qVE6pT3+6wggUDo8urNk0q6A+TDoGlLcyp+TnKYI8g27xZFxZ
	 +l04UNh/c5ZEc8DoWMVWsQ6A/c262m9cbwdMwW4sg7AKvJwtvw4MuOEgWhcoMcYlLLy2a
	 I5OqbhV7E4b0eAO9yJhfiBHsvpGZhUWk7oLVYmFd96d8hJl4FsWqEFsCw4YcK4dCRiKzg
	 mp688mTpNlSvuVpETi3+4Pb79x9mLCKmroEk0L0sQb9ECjdg9wHWPecOmqefsUdnBQadc
	 wh03vFzShwQWop/sijVM5QoXIWdWGioAzI41HF6ccFgdSGUv85430bQ+TeIB43g70Xg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797343885;
	bh=mFQbg9m7vGiMHR5QAzW5VPfV+IaxFTC0BAEIWqgkmDo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dEq0AglHrnBFwjbOuvQxO+aINSYKcCxojPBoPX5yvK5ztxHi5ud2z/cn5CTBrxW6r
	 pOVUX3v3x0+4MPX1zq/z4KQvtT7yhNxvH5Dqm6YqWzgy9rabDYCgZF+Mew+muDyizA
	 TM55DfAv0AbPZko3VXG38mojD8BqJIqSr/SqPEqpouArKPC2aYBE11sWkZQvkrRDxD
	 T2BTBXr+eF5FWIHEEF6HECl7HHYLUJ6vGgsc/zXBgg4Y8m/4LEGm2Qqp7CTELTJB1H
	 lZKr04+eaTIEhQ0s6KAXbgZv39dPGQx+k1Tu4Kl7MLn0TchdA2eJBmNSWva2GKa7gI
	 PDjb5GMyuIBvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 53FA240ADE;
	Tue, 15 Dec 2026 14:11:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 67C83D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:11:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 54CC4405D4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:11:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lMhCKNw9mHwe for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:11:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 61A1A400BB
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=PgNoaiWz
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 61A1A400BB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mFQbg9m7vGiMHR5QAzW5VPfV+IaxFTC0BAEIWqgkmDo=;
 b=PgNoaiWzyJVN6YHWNNBtmSmhi4/YmEfCGQNHOYELxdVFS45/YjzQxFSx6HLBL/WwTx0s586H9zQB/Qo21YuFLw472zcPKxk6Rqx289kxfsW77O1iVEOSzq9hZ+nPTTYLgwO42ujmh8YbMuE0SGBViQGgF364h1IfOA9gvEoiUGECzzEsFGMA7TAnrYvNKDsb05zxGAk8evPydL0O3JPMHXGRwmnz43n6HJipr402k1lsxVtosNzj++zsOTI1ndJdG2Oy2ONIjbilN615qy4myt2aOWvLWZSTwZc/L4Q1AUJCCPV+KDgZIQx1RnLPY4XA1Q71A8vIP2BE7ElfKHphcg==
Received: from PA7P264CA0486.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:3dc::25)
 by GV2PR10MB6960.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:dc::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Tue, 15 Dec
 2026 14:11:15 +0000
Received: from MI3PEPF0000855B.eurprd05.prod.outlook.com
 (2603:10a6:102:3dc:cafe::1b) by PA7P264CA0486.outlook.office365.com
 (2603:10a6:102:3dc::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:11:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000855B.mail.protection.outlook.com (10.167.240.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:11:15 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:12:25 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:10:50 +0100
Message-ID: <3135eec4-ae3c-4df4-8f96-49c50b3589a0@foss.st.com>
Date: Tue, 15 Dec 2026 15:10:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] mailbox: stm32-ipcc: fix binding issue
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Michel JAOUEN <michel.jaouen@st.com>
References: <20261127-upstream_stm32-ipcc-c-v1-0-b5e3503ec0cb@foss.st.com>
 <20261127-upstream_stm32-ipcc-c-v1-2-b5e3503ec0cb@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261127-upstream_stm32-ipcc-c-v1-2-b5e3503ec0cb@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855B:EE_|GV2PR10MB6960:EE_
X-MS-Office365-Filtering-Correlation-Id: 002864fb-542b-43f3-e628-08df5ab547d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|261022105027099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: P1rVzj848tcQ0qH0Ojwgli6Cfbb2WLve5Ni6RFaqMXrVYnZwyHzn/5GBL152ovh2eb5KZTWc2dQfHERcTPMNZrXjAyXo7Bfv0D2as60vR4cqlO+hI/LBycpD3WWCnKhmSTyfqPRv6XTiRJbVs3YBXbjjle1MhHhDKub1tEtCsmQ58XvPoMKLTOd3JkJNRQz0jR7DQqyzljDXlWPJPspWHogUMxFqoz4oYlj0GqcBbX8MFCjLoemrrx98T9FYHFdXRhpUW49WGnFQzqH1FzTq1SzKwCFGYt5sixMEkvEB13T/kq9r+9NvEEBiZbt/uOyj4QnusRBeDQ3o0igjAGWekZ5fof4JDUv+ILVgHY7mgrSW2fJA4q9JE3gVWs3S2+Ppg7W09chcsaVzN+Vu2KTTeAp3LT032gokXhyfn8mb06p1QXYfQNZHaLDSA19m9ANWJDWCcOt4hkPfCybyDB3Ey805cjapRcTXtGA4hePC8xOIMg21uoNO1MM2mGeHC7VeU0yy/mbRqf6iRxzd7QeqFNb39iZvBzkqSLaU+u7RLSxYWhe+EgU4bFt3zg8RDm99vCGVLpz5+z0Jm6ZqmBq+lTr8+i9iYif5UBwhkFCPDhJovyF0igef4TMj575SEbhovxaJLAFmLLjgcNAvncxdCBRfzdwxzY/G+m6yj5MmRxzxyDcrFrSAC/LKrQ6DGID5YRKNuLU8bfYStnCEN2Hg+A==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o8TrnuYKgxYcGzCSXs1O6MaYUWrLUQGqNsuudXEsq3TmQ6BBxfC+2Qyu8LYSgk1nBGSZUk/9pr8Mbvc6Ju/G8XutehZLvWlDE409ck6hP0Z6fHRCM7Oip90bhs/KFbjkwL2LTz1PzsRlL8saUWBGHmzryUX6F/NZLo70XP37xGzObcskbrVskclV98MaP39EwyyMWLDLSsc1oCGyB3tvKgUuEQrntA3yVZnz6zYH2g9Z5X2IJIciRY6HysICVlAU1Z6RS/BVADZy+IV9nDoxSiqGOUvu+QKCD8kCoSFUlhfNmNNNC7V8UaR5M+yaaapNwz3PlxpTpRnCSWOkhqStja3DNShGDMOlOE6A9PJfrSFYO7jufn/6SXS5MO3uJDZ9TKu23LcMxgp7aA47nVNHZ102UQ2sC57m7K7Ozchc3Cl4JbUGtQY5z9GuW24ph5Si
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:11:15.0361 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 002864fb-542b-43f3-e628-08df5ab547d6
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855B.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6960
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



On 11/27/26 17:57, Patrice Chotard wrote:
> From: Michel JAOUEN <michel.jaouen@st.com>
> 
> The proc id is locate at index 0.
> Fix the typo proc_id vs proc-id.
> 
> Signed-off-by: Michel JAOUEN <michel.jaouen@st.com>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/mailbox/stm32-ipcc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/mailbox/stm32-ipcc.c b/drivers/mailbox/stm32-ipcc.c
> index b38c4c393bb..a9da42e27ca 100644
> --- a/drivers/mailbox/stm32-ipcc.c
> +++ b/drivers/mailbox/stm32-ipcc.c
> @@ -114,7 +114,7 @@ static int stm32_ipcc_probe(struct udevice *dev)
>  	ipcc->reg_base = (void __iomem *)addr;
>  
>  	/* proc_id */
> -	ret = dev_read_u32_index(dev, "st,proc_id", 1, &ipcc->proc_id);
> +	ret = dev_read_u32_index(dev, "st,proc-id", 0, &ipcc->proc_id);
>  	if (ret) {
>  		dev_dbg(dev, "Missing st,proc_id\n");
>  		return -EINVAL;
> 
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice

