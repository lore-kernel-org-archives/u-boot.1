Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49625606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IBdrAcDU;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eDd8WpJa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BA2140B5F;
	Thu, 10 Dec 2026 09:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nMIaQicE2F8L; Thu, 10 Dec 2026 09:03:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D120640A99
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796893384;
	b=brtm5fmg6SFekUHbfu1uz2kvKA7aOwMslZ/haXi3gtez8MMYii5ITjp2dS8h8P/BBl42
	 qVo2y1NJLIjqE1Oq0IZpxFPzxA0N91dWDKfqVqH3lQqWB04J4GURRBkG0NJwL0rduR5/6
	 UYw6vo8YtvihsjZ2OqQBpW8+b0kY6j3pTY4QrJxZ15h9OmklIE3+EwA2XkV/l++IrHLjy
	 d37pj2CQo3gkRibaUVq7Wvg6Dol3wCYXmp/NSLDvqshbPu9wICMNO+ULBGGdrIlP11Wv9
	 OxSxxP+mBg2XxxCuebjU8eLMcwdjZOys0vyz6fDkBXauLmVTpEkAlGH//aTU0rRVxOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796893384;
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
	bh=LmVPbwScP2nytayfjNM10LitNLA6CtWFrtm52JQN1zY=;
	b=e3POsiEgdCCy+f+wEGZmJ6ySIGqGQFzfGR4amLzWwqkcgv9WN6fS9Ly64To4gOkxiKTf
	 5P46oKXDxzOG8DqipMU+E7ywVAdIAJCYY1gYgaEByepyBK973togTZEgPklgB9aSz10mx
	 lGTZ9BX9BbEqD9Ux0gPhckI2Lc8kh5XsIhKsfaxjcj9kUw6P6d+XqFDhroi02Z+eSWmKo
	 pBdq44ZfDMStNxOg7R0Pvfnq+XMf4LeHQE/c6WquasVVIUG0MS1EsZ+PQkPCyxJCV1YN1
	 0i/MpRufGsRsNjYZ60UQGtf2cp+k1FCL0wKi7PscOufejvNx6LAcvvSxyQH6yIM5sDw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796893384;
	bh=LmVPbwScP2nytayfjNM10LitNLA6CtWFrtm52JQN1zY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IBdrAcDUsZEosz4LVHbq2k3Hoo+uwpCRgwqaUIIyI7+s68ky5OwKn5CIPZ9dyu80n
	 U50cNZ44pM2P6ObihLtBnoRxwUIumpsTDoHLSxUjagTV3JkSv0vXF+3/vI1WvYBciD
	 icmdMDSm4lcDpArDdclkpm4+byZEKfI56KItDp1/LtWNBU8BzBIX0v14e/AbHO7pcy
	 0V9zBtdagzrUC4pyET5Tscy7H0Fq3fIVKkvR/BvACCwVBNKQu3/LYepbqRQV6Trmpm
	 iefCF2LTfAcDLPQriQEpwBi86vDp22d9GrM9RSzdRgVRnBn5EzaF11/bwstFVZBynz
	 M8Vq8O1rTfBbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D120640A99;
	Thu, 10 Dec 2026 09:03:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C2DA111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:03:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 885A3400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:03:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IlGJtQs40wLU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:03:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C17C440071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=eDd8WpJa
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C17C440071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LmVPbwScP2nytayfjNM10LitNLA6CtWFrtm52JQN1zY=;
 b=eDd8WpJayIbt57s2M1Cg+jB2BQA1Lgzy1ncEF2Y8M1Eoq6Yynsydqtm8uktsAfiBwvyEvqpafBRRXZNCvAn4vY+UFBDVE+U1h0c7Uqrsim/MOj9NP9OAXvcZDZHwIBQHX0U77+Pg6BoBw+S09EPvM/oVtyV2qdo8jHNtKEDBfFbHwx9UgxbwHkMsefIJ46GS41gC62+s5u0whaXXdlsv2xZ8LhiTjSgHz9/8cAJNu9aVtenkIYdLjfVi8Zlb9eJVxXeqSWpfY5DVticPOuCNS8Viw08WvClq0Guze0I52aZuza+UbuDvxatMLyYgNfD0oE77npltNse5S8N5ZN9vNA==
Received: from GV3P280CA0067.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:a::32) by
 DB9PR10MB5331.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:337::21) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.0; Thu, 10 Dec 2026 09:02:47 +0000
Received: from WA1PEPF000099CD.eurprd04.prod.outlook.com
 (2603:10a6:150:a:cafe::77) by GV3P280CA0067.outlook.office365.com
 (2603:10a6:150:a::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 09:02:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 WA1PEPF000099CD.mail.protection.outlook.com (10.167.242.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:02:46 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:04:04 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:02:39 +0100
Message-ID: <8fc1cfea-1305-4878-a6e5-676b351aac75@foss.st.com>
Date: Thu, 10 Dec 2026 10:02:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fastboot: improve the oem format command
To: Mattijs Korpershoek <mkorpershoek@kernel.org>, Guillaume La Roque
 <glaroque@baylibre.com>
CC: <u-boot@lists.u-boot-project.org>, Tom Rini <trini@konsulko.com>, "Carlo
 Caione" <ccaione@baylibre.com>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>
References: <20261201-upstream_fastboot_update-v1-1-8d5d17f7100d@foss.st.com>
 <179630562188.1227555.2747453212244905363.b4-review@b4>
 <7f905c8b-e1e3-41f1-987f-9bc8307bed4e@foss.st.com>
 <xhkdbwlpho79x.fsf@mkorpers-koolstof.csb>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <xhkdbwlpho79x.fsf@mkorpers-koolstof.csb>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099CD:EE_|DB9PR10MB5331:EE_
X-MS-Office365-Filtering-Correlation-Id: 9703694a-5950-4f03-bc3e-08df569c5bec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|10067099003|261026121527099003|56012099006|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: /yLuJDkwSlScGS7uPl8z0I/2E/oLt/rZpS0fbqMFDtYczyNmtrEhsKmpbJ/Kr6nhP9vmKD2ZtU93f4X5Jdz8lZ/wZ+/fBmf+p51V5+pUM5XLIGqD8rn1Y5JIdITRlGiAN+Eb86Ij7QLb5otupUuTe3vfKEaZ2GqlxAe808/UlFHuzJ7DrCbXMlEOfaIummkGluqWTkvfsjVvola6uCUJLT3Arvta1ik7X86WXvVkwAKW+98ERA6EJ6VuMOMADKAgm07TlkWgUiJThdmLETPzlml3RgrXFB8z785O+pIPJiBaDwXVB1gxI52LWw8aKSettLSouSZcdYYrmzmJkwWbw0NGN3F0UhUmGmAZT7kzN5i/PW7i3xjAX7vsLD1qaEUgqlRSnXoKkLNd+h6Uvxlup55FCNccuq2UDUqafzYzvetzRfYfw+ocasXxNC2chd0x+mmAutLGekCDlbXWYIQITEZ8/YvbQTSolHO+eKaDnyUoi8qpLIhMoDy5uiUbFEuWHElXpowk0AO0KpubzxZ6NstKvLg/5Eo1/VkRS1fknlNQCMI+eSuVF9qbigiQUGa5JFWTY9voO6g/BFTOM/UFcFEzK6G+/6WAYKD2+cbg5xOX+lKD0EDIRMaGXC5KP4uadjwDL8zLL/94WM294a3aaEjVURQHVEp3HYjF5II62FGjjwnqtoZEqgBmUZ9Qqf9d36nI4DPKI0wPVcEXB/zBEw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(6133799003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Csf2soseMT4XEtHBAbl6JzcpoL9F9aNYRGDHyRgJigzebv0x96u/XdxBC4CvySW3e+8Tk5F/r40iGfMgZz8/pZ7wuytZZnAe8jzqeU4JCJRJK5osgvzThTkPG0Hj1j7FM/h4TpHp4hN0YXxsefUbiCjwJIUQSATMQkv5hXD8PWuSR+WfojyOqVWMy51WjZANR2k0rOa1o9vyuH9x+PDzFIfOXhMCL52K3S3XrlwcTpGloGoP/VIKPY2vASN1DjjWV3Mca/An5dOBQ4IJWkepUfFrTPMxUbnb0K6W6XtoUW9gpIvsd+yQcfVeicNaUlqOxAdCpNql9V/a9FtwXZDuqf4pX+xQxZsEF0ZjxQc6R+JjIDzXwAS8R+32P7niY6IO9A+t6dlCS9YXErL6PiKGNAsRRsRHUKJr1I0XAXC+lImS0mS/F8QgMjjGw1JlZTEE
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:02:46.5845 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9703694a-5950-4f03-bc3e-08df569c5bec
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099CD.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5331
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 09:43, Mattijs Korpershoek wrote:
> Hi Patrice,
> 
> On Wed, Dec 09, 2026 at 17:42, Patrice CHOTARD <patrice.chotard@foss.st.com> wrote:
> 
>> On 12/3/26 14:47, Guillaume La Roque wrote:
>>> On Tue, 01 Dec 2026 17:44:31 +0100, Patrice Chotard <patrice.chotard@foss.st.com> wrote:
>>>> Display the executed command 'gpt write' with the parameter (content of
>>>> variables 'partitions') on the U-Boot console to provide
>>>> information to user as it is done on other fastboot command
>>>> (oem_partconf and oem_bootbus) and on command errors, provide an error
>>>> message to fastboot tools.
>>>>
>>>> With the patch for example the trace for successful oem format command is
>>>>
>>>> [...]
>>>
>>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
>>>
>>
>> Applied to u-boot-stm32/next
> 
> Usually, fastboot patches go through u-boot-dfu. While I don't mind that
> they go through a different tree, I'd preferred if we would have
> discussed this before.
> 
> Could you please explain why this had to go through u-boot-stm32 ?

Hi Mattijs

Sorry for that.

On U-Boot patchwork, this patch was delegated to my colleague 
Patrick Delaunay.
As i was in charge of collecting all patches delegated either to Patrick 
or me to prepare STM32 pull request i take this patch.

Thanks
Patrice
> 
> I know that I'm not always the most responsive custodian, so if my
> response time is the reason, let me know.
> 
> The patch looks good to me though.
> 
> Thanks
> Mattijs
> 
>>
>> Thanks
>> Patrice

