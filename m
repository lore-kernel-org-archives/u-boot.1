Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAC9606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q0Ha7hHz;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Exs1hB+r
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA715405D2;
	Tue, 15 Dec 2026 14:59:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n1-TOaIBZ7L0; Tue, 15 Dec 2026 14:59:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 21E7840592
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797346760;
	b=CmNGHeMFtsOXfIdMKzNaJBogAmE7sCug2QrVHO6TRiJbuS3RSDUuU60b9AMEODlhmTAR
	 DGz7J1pTuFtO/fSlYiiAL47XNlFTRrjvAHLdA/L77tqgYuLsmVrTBFsTDH1VIeU219/ZY
	 wyKPoC1SVdWywP5LpTCeeyNha16PMrNLr4awySSeskX46tTVXhlhLgoS9nowywBk4w/ev
	 b1f/9KLieQvB4daXcgdVJ0RL0xiWL29e6LClGdu3ub8QQxEreNugu/u0hjv3LK3NFxK5/
	 JCmcovEBkeZoNFfHbPKUQ1pr+EhCxxwMWQ86W/WPDwTp9ZM04EIcNs3iCag1JC7VLbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797346760;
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
	bh=DuHv97+MmEFP+cf/ozMb5lR1HelkugqNsuJWuWq+1tw=;
	b=lJ9Be0ISPfmgdZROEDmhzdWbJ9D+VbbOaRuvBNMXT30451lN96y3Ft+2UzSFHDUtFZEv
	 8+xHHyrEqfyoUexPpxtSIZyJyc0FmtFm0VUsraZ17sR+3/367Vk1Ys9Bt/1vtRfaJM5O2
	 /XMS23qpq0K4dzHIRmdtRli7RLkLHmLE/or/g6vpWhuF758zzZdfb3pxhIQC2mH22KpA2
	 3w9N7PBDg+KzzTpUWRXy1eWeLPO98XPCgilBP42tAziiN4yn4AkWLlAdKHehXcF4H2Jj4
	 +RVZILvfi8KHId20LcaeU+pmv93Ec1U8jmL8ZaS8m7CPQPPfcn/+YBHjZn4QX+Gr+Sw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797346760;
	bh=DuHv97+MmEFP+cf/ozMb5lR1HelkugqNsuJWuWq+1tw=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q0Ha7hHz9TQdDBRumEjZN280TojT9HCJDXS8/cMrFyx0s1uwpLbdT7SiX76AKnapw
	 gCworQtl4Mdh5gA2g8+kBlMkTcjTeuT+GWB+4aQU+/BH0Uzl+n6KKEUygb2WlRU0ts
	 7dZI4mNsnBW7x8VUlCGgEblHPa9pRtqTB97wjqSopxLl+yjZo7XLlQnQ5UBMxEQf6v
	 pAaVuw0A68VrLcaXUUjN7PTn/T+C8qCVO3COsC2AWGVcwP1d1mi+n7Dhri0Ykw3c6l
	 9SarXuE3wobw+3S4QEKMHKK3i7F+vbcUznNTBoDYF02Q2/nzVEd0/FRNf/GflYbafi
	 rUNAoeEgmtmzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21E7840592;
	Tue, 15 Dec 2026 14:59:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D00EA13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:59:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B5E41608BB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:59:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ALMUnxejEk8o for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:59:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4EFC760866
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=Exs1hB+r
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4EFC760866
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DuHv97+MmEFP+cf/ozMb5lR1HelkugqNsuJWuWq+1tw=;
 b=Exs1hB+rWv/lPfdPV5Cj+V7aSDVdi1mQUKz107AarRV3BnD2lT7zIo5GEzyZbHgXd44yDpGCEbnWkEyFJwFubz1wyXlyGjiBPU5090q7z3j5OYtPVJZcJD9O2kpAMGiaJlyL95eqDYml8y1Co/uHVw2Or7Yxxq2YLd7OFOwgCtSOsAiVy2JSxiJdFc01hJfUmdxTZF9HObB7lpXUJhbSG03H2MqC4qBYDjJhErLBxy4fCdMDSKxLiNbrwg3/uLoRtyn20/Z4JN2rxK4ko9gWqjJL3ZgrZcAzVbUSbERc4IZ7Dl8ls86ZJp7fDFAA+SI4yco46ewdBzWdxAdqH8dkxg==
Received: from LO4P123CA0110.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:192::7)
 by GV2PR10MB7512.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:d8::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:59:08 +0000
Received: from ZR1PEPF0000E6BA.eurprd07.prod.outlook.com
 (2603:10a6:600:192:cafe::3a) by LO4P123CA0110.outlook.office365.com
 (2603:10a6:600:192::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:59:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E6BA.mail.protection.outlook.com (10.167.241.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:59:07 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:00:30 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:59:07 +0100
Message-ID: <1bc43493-6f9c-4142-bd14-28721d969c3f@foss.st.com>
Date: Tue, 15 Dec 2026 15:59:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: scmi: do not register clock without a name
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <u-boot@lists.u-boot-project.org>
References: <20261201-upstream_clk_scmi_update-v1-1-1958c7dba537@foss.st.com>
 <33b5e7dd-5afc-4432-a83c-29dc53f7cb8c@foss.st.com>
 <f6cc4195-ac6e-46f1-88a6-d316da0cd8f6@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <f6cc4195-ac6e-46f1-88a6-d316da0cd8f6@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6BA:EE_|GV2PR10MB7512:EE_
X-MS-Office365-Filtering-Correlation-Id: 7da644e4-e288-46ba-09d8-08df5abbf81c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|261021123027099003|10067099003|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 3RiybZlrre5HXWTqGL7AHVw/2YvjTaz0Xk9/5w7DaDkMsfD0pKUor4KOrS/WDiFV1hZVLPillE3J+AUjMw/aNI1kpbA2ZyuM3uDG/GQEL0slb4wNH13+04FnBhM99SAOLn4XAOq+5+9l+3zJtyQbz0UsXmQWPSt/8RBAKSQYt52PZlUopcxiNf61GHdL8fGxnBhlHnZ+n8QaIlOm1BBXE32Fycuxqkacpf/03m1bKaRxohSEH7a+NTW5r+kZVia5HSim040aQhJUAo+Bgb7vN/GdyVRexUj/vbR3wch3YhEExFrITy5eZwETQJMBMb3+pDGZ86fF6cgufrL8dSdraiRmVbMkxuGaumgGeWYbLu3HF9EQSFB6uth7XKBU3ta0kkyik8JutwWt0P3neSUT9U4uVkXWh0mfPY/r0jpwf70lgg5Y2m5fMwd1EVSmqvuOQoFXWTkgPDAcuH7WTwg4pWuxq9oFWxS84/qUoNGYd6wfFvgFURD0EWOeJy2F3bR8ryVTlR5LncgWxnDMg+7by2gp4GhgeW4GJsuaKu/OCkXwv79yg4yd88ekWrv/gdA2jDhNM63l46TWBegnea+ikp8IUU7mo/L58EgWwWmV8BGNNmtuD/92uOsYS8MRAZY1HmurNvQ3EId+FYtT4v+M7j2RQpy67JudaFXug3JdeZk8YtTbd4a4LVYdFHv3XFPBfG/4wWTEl3JFZN53klHU9w==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261021123027099003)(10067099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /U+tdA2gnyn1PrSXgcad5zZc1UVSjBf+PZDxXOnSci9G8+hYjR9k9Vtw7Z/UVtRaYFosn7N4HyeTSwc32vQ0KKD7lrZ2159qSqMoWrnt5Himdq5FLsvN14nz77gGAMfQl5uH0gsgPahiMYEer7yw0n/6oqL9WQd5f6doJhHaZnIBC4DO/gi3JjblGf3uRIRQvSwzmTn7HObOQSwl4G7XcTCeUCVqMr2bjZSrOiaF0hsz3Th//FyOCVg5Ad24GtzT9efNPKR9yvOrPgTXxFaIKVCFCEH5clBbTb70rd80gUX3j9QKMUQnAHS7qoZgpQHpvY1SaO/uLhjuNRBLh3VU3TYkNim1DYsWhufZCOJPtVK4SAh44esnU7y2OAG2fI0dYiNDCeTJ7a+B6jQlKptJio3OJtozYAVxPD/ZdMbuzRT+5G6Du2aUgeeTl805oGjf
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:59:07.7559 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7da644e4-e288-46ba-09d8-08df5abbf81c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6BA.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB7512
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



On 12/15/26 15:54, Patrice CHOTARD wrote:
> 
> 
> On 12/14/26 19:02, Patrick DELAUNAY wrote:
>> On 12/1/26 15:43, Patrice Chotard wrote:
>>> From: Valentin Caron <valentin.caron@foss.st.com>
>>>
>>> Avoid to register SCMI clocks with an empty name. Empty name
>>> signifies that this clock hasn't been exposed to u-boot.
>>
>> minor "u-boot" => "U-Boot"
>>
>> but in fact SCMI clocks are exposed to U-Boot and to Linux,
>>
>> "signifies that this clock hasn't been exposed by SCMI."
> 
> 
> Ok will update when merging 
> 
> Thanks
> Patrice
>>
>>
>>>
>>> $> clk dump
>>>  200000000      7000055         0        |-- ck_bus_bsec
>>>  0              7000056         0        |--
>>>  200000000      7000057         0        |-- ck_icn_p_etr
>>>
>>> $> clk dump
>>>  200000000      7000055         0        |-- ck_bus_bsec
>>>  200000000      7000057         0        |-- ck_icn_p_etr
>>>
>>> Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
>>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>>> ---
>>>  drivers/clk/clk_scmi.c | 8 ++++++++
>>>  1 file changed, 8 insertions(+)
>>>
>>> diff --git a/drivers/clk/clk_scmi.c b/drivers/clk/clk_scmi.c
>>> index 12c7b1e8254..5fe05f2690a 100644
>>> --- a/drivers/clk/clk_scmi.c
>>> +++ b/drivers/clk/clk_scmi.c
>>> @@ -111,6 +111,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
>>>  		if (ret)
>>>  			return ret;
>>>  
>>> +		/* Do not register clk with empty name */
>>> +		if (!out.clock_name[0])
>>> +			return -ECANCELED;
>>> +
>>>  		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
>>>  		*attr = out.attributes;
>>>  	} else {
>>> @@ -128,6 +132,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
>>>  		if (ret)
>>>  			return ret;
>>>  
>>> +		/* Do not register clk with empty name */
>>> +		if (!out.clock_name[0])
>>> +			return -ECANCELED;
>>> +
>>>  		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
>>>  		*attr = out.attributes;
>>>  	}
>>>
>>> ---
>>> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
>>> change-id: 20261201-upstream_clk_scmi_update-4e28dd2235ff
>>>
>>> Best regards,
>>> --  
>>> Patrice Chotard <patrice.chotard@foss.st.com>
>>>
>>
>> Alignment of U-Boot behavior with Linux in scmi_clock_info_get()
>> (as Linux cann't register clock wihtout name).
>>
>>
>> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
>>
>> Thanks
>> Patrick
> 
Applied to u-boot-stm32/next

Thanks
Patrice
