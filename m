Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C431B606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uTo32vz0;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=a/jO4JZF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FFBC60AAE;
	Tue, 15 Dec 2026 10:34:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7LvIZe32tM9e; Tue, 15 Dec 2026 10:34:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6B6460868
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797330877;
	b=GhsAMUhFJNyUMk11+Sp0TEuyMFEgCOx26eAcTCM0GUZWSlI3u1rzDRD8g36z37nm8N/l
	 Qn+4zAVfCoijKT0RAZA7Qwcq/3ORMDkBoujzLdr1Ay1vOcxijkycs6O/ajCGxY3NgsiFR
	 8iObbR3F7atb6UZunhkRFJyXg7ydva/Zmy8m+aPPAo14cslKRH3JwwXT5PgqvivFfe/61
	 3SzjShpn+VHtPJVLHrzEhjqw/JVl4u/16S08b98EPCZSi6xF1bPF4ua94dSYUJph9+Riv
	 /Yq2Vz19ZVMqmkl7T5ZLn/BML2SYR4BFlTF+VUkd7ehZqh0/sR6XzdXMMeIeWhr7CTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797330877;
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
	bh=n0u+tpql1yAIN7Xl0A/Hvp7ZVOW3FHuFC9RBIaspQYE=;
	b=s1zQ4IyUATNS/4WNAAznZO4KlZE+jWYYJnOe5l8DpbMh8HdiRNathwbL7tGZVsClYsjE
	 ROybUI98OKR7ZPG5rcrwbnlomR5/qiqcr6sv3uCKWcTY1yx24zPL6Hi527aTClFBOcQwL
	 VAkKP6kAHPpSRFsf/EJk/PzxL+OvntXpUmzJdeNrnXpDTckJj7P+4RF/yucunKks3l9dO
	 lq5wivgi219h4T7wmEhRpD5IxUjy5V15AjRFhaeYA4AO2giiIiIRQr7A9ErouGQgpXoL6
	 qSrMDsHvENctoxHfBEeU/LFgQ8pbnd0jnrF2DtGHJrDqou8lqZICAmzom6YWo5mkdsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797330877;
	bh=n0u+tpql1yAIN7Xl0A/Hvp7ZVOW3FHuFC9RBIaspQYE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uTo32vz0yLNK3ItbxBPndpBim6u9AzmXnNXqfIEq8trIxRKRs7wndIYhwAKeyodoh
	 OftT5Ncagd69YWaWOSHx+snaAUqED78+5OD9lAGY5k5ry91tO+5dQwhlABnMexoc6N
	 wREW4V7JpMkhyu+QVpSPW30XGPGNB35nqOQSnVmnyqGwj3CY39NU0P+1+8VTGXKfKu
	 7Z/+ONMC/G76KyHw0VPuTQfaydKgZW7+0R2KErOU9QIDQSpYbEsCyPAzVbZjP/4q8g
	 E6DLDayOx9Iwu1MaE7BRpO57+yTXqoOu6lIAuzxP4xMrf68/zQ/U+dXMA8iGDDOizf
	 BA8jWOiCe0C+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6B6460868;
	Tue, 15 Dec 2026 10:34:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C6F37D3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:34:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B88F1405C5
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:34:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 50BC2z50E-s6 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:34:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3241E405AD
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
 header.s=selector2 header.b=a/jO4JZF
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3241E405AD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n0u+tpql1yAIN7Xl0A/Hvp7ZVOW3FHuFC9RBIaspQYE=;
 b=a/jO4JZFjC+JMPxACM60h4F8oWYmqVO85/lh1t1DWxuWOulJwsNwiZvnDhI2Wm1XOdyvtDI5v7Uus8PL9RN3E5EGUR3J59ex1mQ1QkkqtJ1MKqbZbSmeVFZrDAFq1+yCje3mWMfnMWN1/yAYAjsrLBB9iN2diL+15bFg393zhj5DCPqBXd1IPggNvZIYjSIpIvjd1241RA1pkohOIkclWnu/RArGKKVUfap47ciMU6wIPrdwoquPRwQS9vdbHrWQuPD437VpMwmt90uVtauxBDlRoSDg9VsIkEI/hvqcoS1FKOBheolYYFP5VAbYI7NgBEWElF4GdczHehUrZN2BtQ==
Received: from OS6P279CA0141.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3a::17)
 by VI1PR10MB7809.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1c9::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 10:34:29 +0000
Received: from CPH1EPF00000528.eurprd05.prod.outlook.com
 (2603:10a6:e10:3a:cafe::16) by OS6P279CA0141.outlook.office365.com
 (2603:10a6:e10:3a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:34:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF00000528.mail.protection.outlook.com (10.167.241.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:34:29 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:35:51 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:34:28 +0100
Message-ID: <e947bfa7-59f6-499e-89be-c4a547c548a4@foss.st.com>
Date: Tue, 15 Dec 2026 11:34:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 8/8] rng: stm32: update default RNG configuration for
 STM32MP25
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Sughosh Ganu <sughosh.ganu@arm.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?= <maxime.mere@foss.st.com>, Gatien Chevallier
 <gatien.chevallier@foss.st.com>, Nicolas Le Bayon
 <nicolas.le.bayon@foss.st.com>
References: <20261127-upstream_stm32_rng-v1-0-b8b4a9fdc8a8@foss.st.com>
 <20261127-upstream_stm32_rng-v1-8-b8b4a9fdc8a8@foss.st.com>
 <f4e0ea74-1d49-4b50-8d75-d888ceae28bb@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <f4e0ea74-1d49-4b50-8d75-d888ceae28bb@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000528:EE_|VI1PR10MB7809:EE_
X-MS-Office365-Filtering-Correlation-Id: 64661940-541f-4bba-ddaf-08df5a96ffde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: OQwA55irw2Uj54mOQNt8YljRyhyZX3O1VvLRJQdnSXTJ0ClZPLw+AsMT+Rl94LOxhqp3JXwe7kFBC4JifFxI1ai/W7IZn7/iQ7zKhdeANY1omF+Pb1YLFkS7vnY9UeoficBRbHKndE4FGuKErWZWpRLhLAUpfzB0H83a+jMXeRKIEnbSjpjE7nOwiSc4r/ZawMb7hJw8hKe+fuxdZjmAfcYWpqoqT2G7JivRkdJCWAu5xN5Bc8DKRZdB/uPBThhotkDyC08y0WDK5ez4rEkqo3hzUoO24sigoBiDpz+yf0xRlEWUfHIROHuLJzKy23bK6dA5YFgxnv/s1SjyW3QdHPUmQ9aCBf3J7q84o3P94wcQ/ikjFjRAF4IW7Oh/Tp/RgYH0CKUz+r4j0DsW4L+T0Z/oKQAYcOkPE7/IGURyQljtVqUAYNUgdVDZUNIC6pceBuu3e7zRf3XI+56f3rUx7aNdub1CGiN3gVoDfvOxZMb9WH+kWGh78O05+D363Ca5cnhVxkcocO6ISkirHXb36LW3qN3Wc1LY5vb/KisR/OVed2suqCDhe4WN4B52/fM3/vXtOLYV3M+fA1mbqU3zhXVWhDzh3vflddj3so5FlPz4bjE4hxKwhT/AQFPyuJA79YXhxTZIQz4po7kM+irsq0+rY9Wx+7BnZhFAi+b9E48CMkWhaX+sLxdKjPmXQu63fcPLQzUZMQN9Ietc0EtAIQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1FPzdD0TyGtNqucyk1EgiElJFeHp8n3pd2+nsqCPft6z02IEY2oXALfuUbWPGlp4d5JxdGK4YAHRvIy3vWVPhDB3GqBLtMTeQ7umQETD2zwhgfJSxZFLwUV+qvaEPYcu4nXZ6DXsrW012XqWAQ9RIQHhu2iUv7Agn6qKb3dvi7xYPHuJ2WVPBxMTTmciFi68y3RcMRZB5cq51hiiRKN877sgzBU+zW8oWd35ZPqZ9Et5WoAWMCCagrlAixaWako1FnLFqqvhNznLIeqlH2EgcvCThBCKHaOqX1uWS/Gxwgv6CXsae0ZsrK513LPKSi/aJvQbHHZMYtZNs2H0eFaTuOQasQ/ZOKaNRIFATNi0LPo8CGI9+bgJO1peFPHiC1cPfC3fWxem3env9TSwiziwFTxuIJslDerFBZlMsySsxifpKJMQ+bZ0Fdb+zWFhuwoo
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:34:29.3295 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64661940-541f-4bba-ddaf-08df5a96ffde
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000528.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7809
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



On 12/14/26 17:51, Patrick DELAUNAY wrote:
> On 11/27/26 14:04, Patrice Chotard wrote:
>> From: Maxime Méré <maxime.mere@foss.st.com>
>>
>> Use the configuration used for the NIST certification.
>>
>> Signed-off-by: Maxime Méré <maxime.mere@foss.st.com>
>> ---
>>  drivers/rng/stm32_rng.c | 24 +++++++++++++++++-------
>>  1 file changed, 17 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/rng/stm32_rng.c b/drivers/rng/stm32_rng.c
>> index e3ef98e8d5d..27cebc3b3ad 100644
>> --- a/drivers/rng/stm32_rng.c
>> +++ b/drivers/rng/stm32_rng.c
>> @@ -26,8 +26,7 @@
>>  #define RNG_CR_CLKDIV		GENMASK(19, 16)
>>  #define RNG_CR_CONFIG1		GENMASK(25, 20)
> 
> here RNG_CR_CONFIG1 can be removed

Right, RNG_CR_CONFIG1 is no more used, i will remove it.


> 
> or updated to
> 
> #define RNG_CR_CONFIG1_V2	GENMASK(25, 20)
> #define RNG_CR_CONFIG1_V3	GENMASK(27, 20)
> 
> and use the correct mask in next stm32_rng_data

You made reference to TF-A RNG available in ST donwstream (./include/drivers/st/stm32_rng.h):

	#if STM32_RNG_VER_MINOR == 2
	/* MP13 default values */
	...
	#elif STM32_RNG_VER_MINOR == 3
	/* MP25 and MP23 default values */
	...
	#elif STM32_RNG_VER_MINOR == 4
	/* MP21 default values */
	...

But these are only used to defines default value to write in RNG_CR register 
depending on SoC's family but not the RNG_CONFIG1 masks.

> 
>>  #define RNG_CR_CONDRST		BIT(30)
>> -#define RNG_CR_ENTROPY_SRC_MASK	(RNG_CR_CONFIG3 | RNG_CR_NISTC | RNG_CR_CONFIG2 | RNG_CR_CONFIG1)
>> -#define RNG_CR_CONFIG_MASK	(RNG_CR_ENTROPY_SRC_MASK | RNG_CR_CED | RNG_CR_CLKDIV)
>> +#define RNG_CR_CONFIG_MASK	(RNG_CR_CED | RNG_CR_CLKDIV)
>>  
>>  #define RNG_SR		0x04
>>  #define RNG_SR_SEIS	BIT(6)
>> @@ -58,6 +57,7 @@
>>  struct stm32_rng_data {
>>  	uint max_clock_rate;
>>  	uint nb_clock;
>> +	u32 cr_config1_mask;
>>  	u32 cr;
>>  	u32 nscr;
>>  	u32 htcr;
>> @@ -73,6 +73,12 @@ struct stm32_rng_plat {
>>  	bool ced;
>>  };
>>  
>> +static uint32_t stm32_rng_get_entropy_mask(struct stm32_rng_plat *pdata)
>> +{
>> +	return (RNG_CR_CONFIG3 | RNG_CR_NISTC |
>> +		RNG_CR_CONFIG2 | pdata->data->cr_config1_mask);
>> +}
>> +
>>  /*
>>   * Extracts from the STM32 RNG specification when RNG supports CONDRST.
>>   *
>> @@ -276,9 +282,10 @@ static int stm32_rng_init(struct stm32_rng_plat *pdata)
>>  	 */
>>  	if (pdata->data->has_cond_reset && pdata->data->cr) {
>>  		uint clock_div = stm32_rng_clock_freq_restrain(pdata);
>> +		u32 entropy_mask = stm32_rng_get_entropy_mask(pdata);
>>  
>> -		cr &= ~RNG_CR_CONFIG_MASK;
>> -		cr |= RNG_CR_CONDRST | (pdata->data->cr & RNG_CR_ENTROPY_SRC_MASK) |
>> +		cr &= ~(RNG_CR_CONFIG_MASK | entropy_mask);
>> +		cr |= RNG_CR_CONDRST | (pdata->data->cr & entropy_mask) |
>>  		      (clock_div << RNG_CR_CLKDIV_SHIFT);
>>  		if (pdata->ced)
>>  			cr &= ~RNG_CR_CED;
>> @@ -404,9 +411,10 @@ static const struct stm32_rng_data stm32mp25_rng_data = {
>>  	.has_cond_reset = true,
>>  	.max_clock_rate = 48000000,
>>  	.nb_clock = 2,
>> -	.htcr = 0x969D,
>> -	.nscr = 0x2B5BB,
>> -	.cr = 0xF00D00,
>> +	.htcr = 0x6688,
>> +	.nscr = 0x2E649,
>> +	.cr = 0x08F01E00,
>> +	.cr_config1_mask = GENMASK(27, 20),
> 
> .cr_config1_mask = RNG_CR_CONFIG1_V3,

As discussed, we will keep the current cr_config1_mask = GENMASK(27, 20),

> 
>>  };
>>  
>>  static const struct stm32_rng_data stm32mp21_rng_data = {
>> @@ -416,6 +424,7 @@ static const struct stm32_rng_data stm32mp21_rng_data = {
>>  	.htcr = 0xAAC7,
>>  	.nscr = 0x01FF,
>>  	.cr = 0x00800D00,
>> +	.cr_config1_mask = GENMASK(27, 20),
> 
> .cr_config1_mask = RNG_CR_CONFIG1_V3,

ditto

> 
>>  };
>>  
>>  static const struct stm32_rng_data stm32mp13_rng_data = {
>> @@ -425,6 +434,7 @@ static const struct stm32_rng_data stm32mp13_rng_data = {
>>  	.htcr = 0x969D,
>>  	.nscr = 0x2B5BB,
>>  	.cr = 0xF00D00,
>> +	.cr_config1_mask = GENMASK(25, 20),
> 
> .cr_config1_mask = RNG_CR_CONFIG1_V2,

ditto

Thanks

> 
>>  };
>>  
>>  static const struct stm32_rng_data stm32_rng_data = {
>>
> 
> with proposed modifications:
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick
> 
> 
> 
> 
> Regards

