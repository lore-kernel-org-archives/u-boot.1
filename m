Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4633F606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wUkayiU1;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hr+f4W4P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7B0E40E10;
	Wed, 16 Dec 2026 08:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kHD0YZCvbDQj; Wed, 16 Dec 2026 08:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E48140D92
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797408862;
	b=NTfeN5fsrFvxhfKYHVIl7KsAzDiGYze2TL1bXB2dQMRFAXk7qi2a1mSdmavG84N4DfzH
	 wEuGPldlm4+ltUrJW1ZIShFVbjwYGB5FJiwSr0MoLIE+vI0WYvHN+r8WtRLSwBsNRkRc0
	 n1UIO5jMbsmZ9d5rtBa5gE5KQgRdSFWJSfKhj50bvta9923DLzRA/U4y0U7RtUatYm2zC
	 Zs94459NYMQG+OC7oFKV3eXFS3xSSuCE8U5MZEJX6uoRHaH2FRu7fHvoTkwRY+QEKyKiK
	 zVOjmkWaSBOMPFjQ7IJpusjO3RSsOA/zL2m7SXXSczzclIeKIBi4/8CCgvn9ABiaERQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797408862;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=pBOigHy+KXHQqnHzE7yBEREFalshuvG69U6/peZ+PUE=;
	b=Twh4/HSjHs1HraGZ3W8QmE07TCfGEjB0npG1aB3F/VCaVDpsvu0736BEZYeZXzE/pNZ3
	 yEg/E6DG1tBw3dgufKcLVacpmeBGXrd/FhuSR87I38paRGS4bDPwXQXDyXwBJNJh0R/jt
	 Bx0tulmUlVCTn5pFXse+QxqCHpV6oNZI+M35FkI0JqJYeIchbGGHPuBPxmOHeonCBbWo+
	 v2FPq4WQ4XBg8npI3Qq5VtaB2+8ya4Q/k7dmzs+i+O60w+3ts3m8SymdWOIQH+XdNhOz9
	 n5vaiHsyOezE24+mgKapyu/gOsZlgnCN/cJbEhy3CJ8/RCiAR57ackMqVYJYvcp0tzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hr+f4W4P;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797408862;
	bh=pBOigHy+KXHQqnHzE7yBEREFalshuvG69U6/peZ+PUE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wUkayiU1zLfbPqaKGYa4m7FqIBbdRLZxdf2PZa1ght6yAG+eQ1Gy8jJSitUaa/6PS
	 v2osbKa+6NZhgxBtq8Il+d52zuXjhMyrpjn7gvGqT+0qzYTtdPZNbuchNW8vK8tFuh
	 GUsDCZE4zXs+0NMJVEJPO+J+NZyeqhgdw2g2XOkKGOVmnB+tEjruM+s+t8DmU8MeYo
	 ZuR+gbyimcMldBUCS7mrDC3QKg300j2zoHVY0gO+YFQPnNLaCPW89ZsLbOOlcmrUo2
	 bgGkFg1ozT0hWrQ83rZguzW99XCBJZdAKh4foqSyvknDydIKmxbsHwqeqRan4aad1e
	 JWXaUdmdZYdfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E48140D92;
	Wed, 16 Dec 2026 08:14:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F9851BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:14:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3F27040D92
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:14:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fE_ZzoJ65YHQ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:14:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08EB640CDB
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=hr+f4W4P
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 08EB640CDB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pBOigHy+KXHQqnHzE7yBEREFalshuvG69U6/peZ+PUE=;
 b=hr+f4W4PI/+MSWj88o+e6lqQS2tnezhoycWMiEedk1DxIRBr1nqRYwo7gxbYuYhLqBEJXWx+RuPyGJWlqKso5IdT7hU049ulV85X9H131w/Km2GpNC3MP/SfvMXfyDYw8bWdU83HaVKcFdmFQ8oDS3L1+9RverVLfi/fldbvJehLLQLed1Faua5nO10BqSI/1rdQuvkfn1x1PazSYgbmJjwuRu0TRdZ2JY6K0qHXJEehAFLNEffV+bJxjV5CHjCYm1PSwlojPt3+7KQdbCboMr/O0HGkKbb/Kb1NotBqkSDPm6zYhfWMSOIZakkNYJy9bZg/vy1VhMss+MsX7t8eKQ==
Received: from DUZPR01CA0196.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::23) by GVXPR10MB8661.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:1e5::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:14:09 +0000
Received: from DU2PEPF00028CFE.eurprd03.prod.outlook.com
 (2603:10a6:10:4b6:cafe::9) by DUZPR01CA0196.outlook.office365.com
 (2603:10a6:10:4b6::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:14:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028CFE.mail.protection.outlook.com (10.167.242.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:09 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 09:15:32 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 09:14:08 +0100
Message-ID: <77990f0d-7ec0-47a9-aa9f-2ecd5a092da6@foss.st.com>
Date: Wed, 16 Dec 2026 09:14:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] tools: fwumdata: fix redundant metadata buffer overlap
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>, Tom Rini
 <trini@konsulko.com>
CC: <u-boot@lists.u-boot-project.org>, Sughosh Ganu <sughosh.ganu@arm.com>,
 Kory Maincent <kory.maincent@bootlin.com>
References: <20261126-fix_tools_fwumdata-v3-1-e321d2a62390@foss.st.com>
 <CAC_iWjKcsJWy_jQkAA=HxcZyKtzQorGczktEE7P41OSjPd9azA@mail.gmail.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <CAC_iWjKcsJWy_jQkAA=HxcZyKtzQorGczktEE7P41OSjPd9azA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFE:EE_|GVXPR10MB8661:EE_
X-MS-Office365-Filtering-Correlation-Id: 2304c6b9-4e42-404b-5d5a-08df5b4c8f8c
X-LD-Processed: 75e027c9-20d5-47d5-b82f-77d7cd041e8f,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|82310400026|1800799024|10067099003|6133799003|4143699003|11063799006|22082099003|18002099003|56012099006|261009223027099003|13003099007|261028144727099003|261102123227099003|261022115727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: QX23oYw8rvF7ywd+yw2H0EtKLcny11OvtSU/83HfMOBRbrGRosfNFb7jNVeC3B2p5bpBoDqBBc1QSyWY6UEeVthMIVIRTZ3qBhs7AaQXbs6859GlkQrSMCAgtBOhBFAdVF4A4vMl01W5RpBr7qGj7u28Tq/IvmPmAsaEk8PezZJB+xa7RU8Bm0reo04PQsOCwDM2lrA4YK+MZbTEfNBY+1EjE1GNshT496IxwJQ0bk7J2VeN5RqZUANSl31NaNgKO1qvYKx0BwA83mMxm2QKeX141QOlA07hj/vZCf4PFk6x4zyMKVSm4ggrAEvyUw0W1s4b/qTY1Q+MdLtwJsNpM+suSgrQ27oVf33xl4957teXAxkA0Uas2/+PiN6C57SRExCwChxc5PUYcH3O3jZx55ZAdPUOb/gl+GFqx8dwzGOb8V5ukkbo0xJE2GInT6G2Uqn9WjBd/KFsqxKFIzvFdUX/wAOqlOT74PlmDUhPafhGKx9YyNwlGBpdwuB7/eZfGBqkdhPDUYj+QzxfBpDtInH5Dwsmv5yJf52CIgKaxGqdtXRmrE4Va2bmBgk7FMz3hl3aXiMfJexGVCbRgmkoXlzID6bdORT+mVCongjSm03j4p3ZDONZqU/8J0ko8n27VjN8MURKb4+udDkj7j+Xvw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(82310400026)(1800799024)(10067099003)(6133799003)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261009223027099003)(13003099007)(261028144727099003)(261102123227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: I2LP4cZqcQQL2IIz5xYyuxqM81vBcbS8JnrNqnDJ0WNnbrI4oisrriuvS/ZaFs0KZ/lhssFOFDGNfj7M6DffYhSsG74CpkMoO1/jcej5wLAw+QXZmEgvwdyKYg4jTocMl8yG7DIVZ0pnP9aR71owqY42cMsY26hYVMO37aCX5QMCvhJuNeiWBdnxOzJJtEvL/nO+VTpNEaGyG7QurqvTe5Ferx70Vdoa3up83czyoLRLe9BEJdaVsEBAS5OkiIO5+yWIaTjBWQjdqQMfjdL/SSvnexUide8iRKjP4BjQ0iziu0fI6GMdSA60QzO58pNSPePmZOa5vE01N192Bc0ZxiY3E0s9oM7C5cq9ZLJ9uktrrN9QZbdipNJ0W3bkFDScXoaCFgGf/EXOOEnY6oEJrvetTwsGz2sX89gLh8aI617kUDzudoh9UFIHTfTnHXR3
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:09.2776 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2304c6b9-4e42-404b-5d5a-08df5b4c8f8c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFE.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8661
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

On 11/26/26 12:05, Ilias Apalodimas wrote:
> Thanks Patrice.
> 
> Tom can you pick this up directly? I am not mainiatining any FWU bits
> but this has been assigned to me. I'll mark it as accepted once you do
> 
> Thanks
> /Ilias


Hi

Gentle reminder

Patrice

> 
> On Thu, 26 Nov 2026 at 11:58, Patrice Chotard
> <patrice.chotard@foss.st.com> wrote:
>>
>> read_metadata() allocates a single buffer holding both metadata copies
>> (calloc(2, mdata_size)) but accesses each copy through &mdata[id], where
>> mdata is a "struct fwu_mdata *". That stride is sizeof(struct fwu_mdata),
>> i.e. the 16-byte common header only, not mdata_size, so reading the
>> second copy overwrites the body of the first and the two copies overlap.
>>
>> When both copies are identical the overlap is harmless, but as soon as
>> they differ (e.g. after an interrupted update, the exact case the tool is
>> meant to recover) the primary is corrupted: for V2 the metadata_size
>> check then reads garbage and the tool aborts with a bogus size mismatch,
>> for V1 it silently operates on a mixed view and can write it back to both
>> copies.
>>
>> Index the copies by byte offset (mdata_size) through a small mdata_copy()
>> helper instead of struct-typed pointer arithmetic. Both copies are
>> guaranteed to share the same size (checked in parse_config()).
>>
>> Fixes: 02673659e813 ("tools: Add support for fwumdata tool")
>>
>> Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> Acked-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
>> ---
>> Changes in v3:
>> - Add Fixes tag
>> - Rename mdata_copy() to mdata_get_copy()
>> - Link to v2: https://patch.msgid.link/20261119-fix_tools_fwumdata-v2-1-ce6c95f40988@foss.st.com
>>
>> Changes in v2:
>> - Rebase on v2027.01-rc2.
>> - Remove Assisted-by: Claude:claude-opus-4.8.
>> - Gather reviewed-by.
>> - Link to v1: https://patch.msgid.link/20260818-fix_tools_fwumdata-v1-1-816acb404c13@foss.st.com
>>
>> To: u-boot@lists.u-boot-project.org
>> To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
>> Cc: Sughosh Ganu <sughosh.ganu@arm.com>
>> Cc: Kory Maincent <kory.maincent@bootlin.com>
>> Cc: Tom Rini <trini@konsulko.com>
>> Cc: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>> Way to reproduce/check the issue is fixed :
>>
>> cd /tmp
>> cat > gen_mdata.py <<'PY'
>> import struct, zlib
>> def build(active, prev, bank_state, img_guid_byte):
>>     version=2; num_banks=2; num_images=1
>>     sz_mdata=16; sz_ext=16; sz_desc=8; sz_img_entry=32; sz_bank_info=24
>>     per_image=sz_img_entry+sz_bank_info*num_banks
>>     total=sz_mdata+sz_ext+sz_desc+per_image*num_images
>>     ext=struct.pack('<IHH4BI', total, sz_mdata+sz_ext, 0, *bank_state, 0)
>>     img_entry_size=sz_img_entry+sz_bank_info*num_banks
>>     desc=struct.pack('<BBHHH', num_banks, 0, num_images, img_entry_size, sz_bank_info)
>>     body=bytes([0x11]*16)+bytes([0x22]*16)
>>     for b in range(num_banks):
>>         body+=bytes([img_guid_byte+b]*16)+struct.pack('<II',1,0)
>>     payload=struct.pack('<I',version)+struct.pack('<II',active,prev)+ext+desc+body
>>     crc=zlib.crc32(payload)&0xffffffff
>>     return struct.pack('<I',crc)+payload
>> open('mdA.bin','wb').write(build(0,1,[0xFC,0xFE,0,0],0x30))  # active=0
>> open('mdB.bin','wb').write(build(1,0,[0xFE,0xFF,0,0],0x50))  # active=1
>> PY
>> python3 gen_mdata.py; cp mdA.bin mdA2.bin
>> printf '/tmp/mdA.bin 0x0 0x78 0x78\n/tmp/mdB.bin 0x0 0x78 0x78\n' > cfg_diff.config
>> printf '/tmp/mdA.bin 0x0 0x78 0x78\n/tmp/mdA2.bin 0x0 0x78 0x78\n' > cfg_same.config
>> printf '/tmp/mdA.bin 0x0 0x78 0x78\n' > cfg_single.config
>>
>> echo "===== FIXED: differing redundant copies (previously: 'Cannot read metadata', rc=234) ====="
>> /tmp/fwumdata_fixed -c cfg_diff.config 2>&1 | head -8; echo "rc=${PIPESTATUS[0]:-$?}"
>> echo; echo "===== FIXED: identical redundant copies (regression check) ====="
>> /tmp/fwumdata_fixed -c cfg_same.config 2>&1 | head -6; echo "rc=$?"
>> echo; echo "===== FIXED: single copy (regression check) ====="
>> /tmp/fwumdata_fixed -c cfg_single.config 2>&1 | head -6; echo "rc=$?"
>> rm -f /tmp/gen_mdata.py /tmp/md*.bin /tmp/cfg_*.config /tmp/fwumdata_fixed
>>
>>     ===== FIXED: differing redundant copies (previously: 'Cannot read metadata', rc=234) =====
>>     Metadatas valid but not equal, use first one as default
>>     FWU Metadata:
>>             Version:            2
>>             Active Index:       0
>>             Previous Index:     1
>>             CRC32:              0x38e2fed9
>>             Metadata Size:      120 bytes
>>             Descriptor Offset:  32
>>     rc=0
>>
>>     ===== FIXED: identical redundant copies (regression check) =====
>>     FWU Metadata:
>>             Version:            2
>>             Active Index:       0
>>             Previous Index:     1
>>             CRC32:              0x38e2fed9
>>             Metadata Size:      120 bytes
>>     rc=0
>>
>>     ===== FIXED: single copy (regression check) =====
>>     FWU Metadata:
>>             Version:            2
>>             Active Index:       0
>>             Previous Index:     1
>>             CRC32:              0x38e2fed9
>>             Metadata Size:      120 bytes
>>     rc=0
>> ---
>>  tools/fwumdata_src/fwumdata.c | 33 ++++++++++++++++++++++++---------
>>  1 file changed, 24 insertions(+), 9 deletions(-)
>>
>> diff --git a/tools/fwumdata_src/fwumdata.c b/tools/fwumdata_src/fwumdata.c
>> index 44195ce2bf2..08eff1bb1b7 100644
>> --- a/tools/fwumdata_src/fwumdata.c
>> +++ b/tools/fwumdata_src/fwumdata.c
>> @@ -246,21 +246,35 @@ static void update_crc(struct fwu_mdata *mdata, size_t size)
>>         mdata->crc32 = crc32(0, (const u8 *)&mdata->version, size - sizeof(u32));
>>  }
>>
>> +/*
>> + * Return a pointer to metadata copy @id inside the contiguous buffer.
>> + * Copies are laid out mdata_size bytes apart, which is not the same as
>> + * sizeof(struct fwu_mdata): the latter only covers the common header, so
>> + * indexing mdata as an array of struct fwu_mdata would make the copies
>> + * overlap. Both copies are guaranteed to share the same size (checked in
>> + * parse_config()).
>> + */
>> +static struct fwu_mdata *mdata_get_copy(int id)
>> +{
>> +       return (struct fwu_mdata *)((u8 *)mdata + id * devices[0].mdata_size);
>> +}
>> +
>>  static int read_one_metadata(int mdata_id, size_t size)
>>  {
>> +       struct fwu_mdata *md = mdata_get_copy(mdata_id);
>>         int ret;
>>
>>         ret = open_device(&devices[mdata_id]);
>>         if (ret)
>>                 return ret;
>>
>> -       ret = read_device(&devices[mdata_id], &mdata[mdata_id], size);
>> +       ret = read_device(&devices[mdata_id], md, size);
>>         if (ret)
>>                 return ret;
>>
>> -       if (mdata[mdata_id].version != 1 && mdata[mdata_id].version != 2) {
>> +       if (md->version != 1 && md->version != 2) {
>>                 fprintf(stderr, "Invalid metadata %d version: %u\n",
>> -                       mdata_id, mdata[mdata_id].version);
>> +                       mdata_id, md->version);
>>         }
>>
>>         return 0;
>> @@ -283,12 +297,12 @@ static int read_metadata(bool update)
>>         if (ret)
>>                 return ret;
>>
>> -       if (validate_crc(&mdata[0], alloc_size) < 0) {
>> +       if (validate_crc(mdata_get_copy(0), alloc_size) < 0) {
>>                 fprintf(stderr,
>>                         "Warning: Primary metadata CRC validation failed\n");
>>                 mdata_mod = update;
>>         } else {
>> -               valid_mdata = &mdata[0];
>> +               valid_mdata = mdata_get_copy(0);
>>         }
>>
>>         if (have_redundant) {
>> @@ -296,16 +310,17 @@ static int read_metadata(bool update)
>>                 if (ret)
>>                         return ret;
>>
>> -               if (validate_crc(&mdata[1], alloc_size) < 0) {
>> +               if (validate_crc(mdata_get_copy(1), alloc_size) < 0) {
>>                         fprintf(stderr,
>>                                 "Warning: Secondary metadata CRC validation failed\n");
>>                         mdata_mod = update;
>> -               } else if (valid_mdata && mdata[0].crc32 != mdata[1].crc32) {
>> +               } else if (valid_mdata &&
>> +                          mdata_get_copy(0)->crc32 != mdata_get_copy(1)->crc32) {
>>                         fprintf(stderr,
>>                                 "Metadatas valid but not equal, use first one as default\n");
>>                         mdata_mod = update;
>>                 } else {
>> -                       valid_mdata = &mdata[1];
>> +                       valid_mdata = mdata_get_copy(1);
>>                 }
>>         }
>>
>> @@ -313,7 +328,7 @@ static int read_metadata(bool update)
>>                 fprintf(stderr,
>>                         "No metadata valid, use first one as default\n");
>>                 mdata_mod = update;
>> -               valid_mdata = &mdata[0];
>> +               valid_mdata = mdata_get_copy(0);
>>         }
>>
>>         if (valid_mdata->version == 2) {
>>
>> ---
>> base-commit: ecdcf9e365df6249a57cd8cc946e7026804ff4ae
>> change-id: 20260818-fix_tools_fwumdata-cbef1098ff7e
>>
>> Best regards,
>> --
>> Patrice Chotard <patrice.chotard@foss.st.com>
>>

