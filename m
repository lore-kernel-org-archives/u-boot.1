Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057FF606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 07:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SmVrRapq;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=onbrBEnk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC54040547;
	Tue, 15 Dec 2026 07:39:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HlHf9c4GNlln; Tue, 15 Dec 2026 07:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B5AE4054A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797320339;
	b=EhOOmmDJs4a99r51xNWEDp8jUZ1kuqPQkyCFivpGrmfFSUV0uhXb9C7Z5kTh6r1B4xq2
	 WAIeLBGVxz+9Fb4QKy+911tYJ5VOMIEMkwYxOHWas7EREnV+7sd059rjlnJfDhKcxYBSQ
	 KRImWWph7PH1TScKl2Mub9dF05IRe1eaOozs4wNwNV7OkPwHn8HuTjqaZhb/WUxSPK26+
	 AQraVOJJAwEf/BphufpNDRBxHOBE3XlUs5mVNUm8xjzN8FhUc9XBEbXXB6aH53idJivRR
	 2I1N9sCyEkYSxo37c/h+fMoAupTBshnDJl4ODnjT/AFwjojaXkoBKI3R345G2LaDeBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797320339;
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
	bh=laUWHbiauR+sDoSO0HsOVJfBWdCXPPGqFptM6yDF0VQ=;
	b=rg50BNI/AJdpIUwPhAyZEoXkfNXtpjd+kd1SawSnfc1PMH4V+xcikpcZV/bx9yzIWEXn
	 TsbWynxlttNtKfD6DU601XHQXn73ynvbZOB1a3arHq1aChSCCghuT0BCEg46d4KbGGtUB
	 bqQVFFnce5gkhM0TdBNAA6oco36gB2bCBYUgZIMFmv/VA4oKxSwfudonwPoP69XqJ0khi
	 D2n/e3rqFUixR/3mf8DP7wwpTcyR++CoJJZeGARVoTdn0CQ2txwYcvR3XIBLxSrYCO+KG
	 eijb1J1RS+Os2y7xZkseRwRObUlJlrUai/Irwcudu7aujQKUTs0Cm8Jsn4mThp/5jIg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797320339;
	bh=laUWHbiauR+sDoSO0HsOVJfBWdCXPPGqFptM6yDF0VQ=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SmVrRapqH9s/csaHrwoOnZWwyBXpkbleEHTbDv6QIfLmKuoTCN4IQwTTSrQmEjrYG
	 nt6EL/yF+RIIQqdle+/flwaMq467KwsD+R+CFy3EP66kE1GVZAQw25H8CvwkhDFfyr
	 HJ32aj2AoqAiAjzeFphDh9n8rrCK/HJjvLk9yELTeKLo+2aeKHCGofADlblMBkdXr+
	 qh3CumPnAakkPNqOpwnn8G4NeL7e9slzjmeQxyj2cVPAK0AkCBmQlxjYohqIHs/etr
	 hqG4EPqhzpmUToiOd1jb9F+nMkV5aFuODUURWj7QGyWrNIlRlfnrbtEtS6mk4Pw1vW
	 rx7dJlpHgL/NA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B5AE4054A;
	Tue, 15 Dec 2026 07:38:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 33E87D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:38:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2572E80D13
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:38:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uXF0qqKpBAKu for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 07:38:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EBACC80CCC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=onbrBEnk
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EBACC80CCC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=laUWHbiauR+sDoSO0HsOVJfBWdCXPPGqFptM6yDF0VQ=;
 b=onbrBEnkRHjrs1b8DsN/4jMw90RwyYg5QUoR1N/zZiHVHEHhjwZ2tUiYe1EcFF+Pxe2ZjYZemd8APSE0NtUxW+iV8iPIcNSBbsBUZFngFH7Z/pS4HDRn4ycatPZ3hLpXusM+vwf2/YRPlEUdcgmcecG6TvigEN9cY1RVpsCtbNzjaNNbHy7QuCAKPGmMILrFmmkmh565IC6EOvnty/vyv/2roxXXMJnPqffRFcfK9Q1RDvEhPoveSGWW3T4N4j/fT9IR9N9Mp8xYw1OqyZ+nggh3Q6400FAg+lkOqIQDbevbUybAesd12vO9iWYlnhVTxeURQ2QeJxwjUPJM7s9cdw==
Received: from DU2PR04CA0210.eurprd04.prod.outlook.com (2603:10a6:10:28d::35)
 by AM0PR10MB3297.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:182::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 07:38:45 +0000
Received: from DU2PEPF00028CFC.eurprd03.prod.outlook.com
 (2603:10a6:10:28d:cafe::48) by DU2PR04CA0210.outlook.office365.com
 (2603:10a6:10:28d::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 07:38:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028CFC.mail.protection.outlook.com (10.167.242.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 15 Dec 2026 07:38:45 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 08:40:09 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 08:38:20 +0100
Message-ID: <463f161f-674f-464d-9f81-09ae504eec6b@foss.st.com>
Date: Tue, 15 Dec 2026 08:38:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] pinctrl: Increase length of pin name buffer
To: Vincent Jardin <vjardin@free.fr>, <u-boot@lists.u-boot-project.org>
CC: "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, Stefano Babic
 <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>, Fabio Estevam
 <festevam@gmail.com>, David Lechner <dlechner@baylibre.com>, "Mikhail
 Kshevetskiy" <mikhail.kshevetskiy@iopsys.eu>
References: <20261214231819.4099429-1-vjardin@free.fr>
 <20261214231819.4099429-2-vjardin@free.fr>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261214231819.4099429-2-vjardin@free.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFC:EE_|AM0PR10MB3297:EE_
X-MS-Office365-Filtering-Correlation-Id: 31bf1857-4a9a-404f-c1f8-08df5a7e7347
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|4143699003|3023799007|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info: fUh0eQygIj+enRQflS+7gpVAUFg5uMvX0hTl/v7C5nFfOGvon6SXzjIw7/JSLp1sxGstc/6ZIZCiMl2w1d1EXW0eTq14+kOApbJUvh2ivsNsTLaWRG00dtwvo7Go+ScF/3w3VucqyvJQ6KifPJnSVwRja/CvMW1yJZ/wVFYwQImNZvR5HibsXaffVF46l3ABBg6EzEs3DbJZeZ0YqrZ/i9RqbZvuDBhy69e8U+M5R9x2tQkLsR1UG6vNogpVAFC/XrAN5xTUUVJ0R29oxmuHPZGjT8+7dpm8XgA50O7mtxp880yBHPJJTdQgGhy5Fk12HcZq4tZ843xzrTOaE7mXrybNkkVzbE1TcHnSdqiDnmwWZcBRf3hu6um+5BU2f674XT1H1qj3TmB7Ee1j50e9r8RIUpCjbWROyaH1SOz1gNS81PC4K1cSzt5E9v0kbndRc9PgBGHPfsA5LABlma2jL/xDgNwhrRn6s+4CB5UGOimgnoxgkf+C5A1zfo27mWt4pFuwJci2ax0pgcjViH22sklzON9lVKWm7a3qzh/Qup601nST3YcIcKv9VOZD0IaILbXuPojtDz2hWjLvzgQWw3jbTBbliMcZsAdkSRLSWVGLTCjJR3WwxUZAvq1xMCyU04g/0K81x8cexXVSnEpPquC9hDp02boAWCNLecDwuz+B3ZDKatZjLax6RLvvjXkECI9g0pe1MbewQT05Dv/FABUg/Mxd6ubQxOeC+G/0cS4XmjxBF2mN8Qr/13F+qXzn
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007)(15866825006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sVKBYMnQ1aRiL7GLyDfiE6uzmVmpayKwEhUk4fmU/mE8AWCnU9R0ZViegmykAYVKw31H6+P6oIhuKTAEDDGAqHxgOTFOM7VF+u6vOcgNDU6F1G3mdxUALs6aVYbH7RdSw28K1Sag1deqoYOpcwUty/J3E3UW0g0qtzRsm0zX4lRadlwk+tuLRvzLlCltqUaGq7vD9nRhzU3M6NxYOesvuVLDg4hZoz824PrEja8IJXohS62ZtzMGhbcXLT0GE1FXnzPiAX4QO59ECg1bcNbys4KSmAiMn4LusC3+wT7+OQHD14wo2fwgDZlE3CNXQSxkqCCg31OO4COeNd3T2RqGpRkOCRb4dowdHtfmcfxrklv3tozx86DwrMsUdomnUukG4cud10uMt0GeXw5f9dq5TqwSfAqdwGTGO4RutmMWZP5zJEM772L/mKmK3Vg5J7oQ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:38:45.5206 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31bf1857-4a9a-404f-c1f8-08df5a7e7347
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3297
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



On 12/15/26 00:18, Vincent Jardin wrote:
> pinmux status copies each pin name into a buffer of PINNAME_SIZE bytes
> which is too short for some platforms.
> 
> On the LX2160A, xspi1-data74 and xspi1-data30 both become xspi1-dat:
> 
>   => pinmux status xspi1-data74
>   xspi1-data74 not found
> 
>   => pinmux status xspi1-dat
>   xspi1-dat : flexspi
>   xspi1-dat : flexspi
> 
> Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> Link: https://lore.kernel.org/all/ax--CuE2f32nxmut@lxl00025.wbi.nxp.com/
> ---
> 
> Changes in v2:
> - New patch: the pad-mux names are cut for pinmux status (Vladimir)
> 
>  doc/usage/cmd/pinmux.rst     | 58 ++++++++++++++++++------------------
>  include/dm/pinctrl.h         |  2 +-
>  test/cmd/pinmux.c            |  4 +--
>  test/py/tests/test_pinmux.py | 40 ++++++++++++-------------
>  4 files changed, 52 insertions(+), 52 deletions(-)
> 
> diff --git a/doc/usage/cmd/pinmux.rst b/doc/usage/cmd/pinmux.rst
> index c066db1770c..40a5d272453 100644
> --- a/doc/usage/cmd/pinmux.rst
> +++ b/doc/usage/cmd/pinmux.rst
> @@ -48,43 +48,43 @@ Example
>      dev: pinctrl
>      =>
>      => pinmux status
> -    P0        : UART TX.
> -    P1        : UART RX.
> -    P2        : I2S SCK.
> -    P3        : I2S SD.
> -    P4        : I2S WS.
> -    P5        : GPIO0 bias-pull-up input-disable.
> -    P6        : GPIO1 drive-open-drain.
> -    P7        : GPIO2 bias-pull-down input-enable.
> -    P8        : GPIO3 bias-disable.
> +    P0                  : UART TX.
> +    P1                  : UART RX.
> +    P2                  : I2S SCK.
> +    P3                  : I2S SD.
> +    P4                  : I2S WS.
> +    P5                  : GPIO0 bias-pull-up input-disable.
> +    P6                  : GPIO1 drive-open-drain.
> +    P7                  : GPIO2 bias-pull-down input-enable.
> +    P8                  : GPIO3 bias-disable.
>      =>
>      => pinmux status P0
> -    P0        : UART TX.
> +    P0                  : UART TX.
>      =>
>      => pinmux status -a
>      --------------------------
>      pinctrl-gpio:
> -    a0        : gpio input .
> -    a1        : gpio input .
> -    a2        : gpio input .
> -    a3        : gpio input .
> -    a4        : gpio input .
> -    a5        : gpio output .
> -    a6        : gpio output .
> -    a7        : gpio input .
> -    a8        : gpio input .
> -    a9        : gpio input .
> +    a0                  : gpio input .
> +    a1                  : gpio input .
> +    a2                  : gpio input .
> +    a3                  : gpio input .
> +    a4                  : gpio input .
> +    a5                  : gpio output .
> +    a6                  : gpio output .
> +    a7                  : gpio input .
> +    a8                  : gpio input .
> +    a9                  : gpio input .
>      --------------------------
>      pinctrl:
> -    P0        : UART TX.
> -    P1        : UART RX.
> -    P2        : I2S SCK.
> -    P3        : I2S SD.
> -    P4        : I2S WS.
> -    P5        : GPIO0 bias-pull-up input-disable.
> -    P6        : GPIO1 drive-open-drain.
> -    P7        : GPIO2 bias-pull-down input-enable.
> -    P8        : GPIO3 bias-disable.
> +    P0                  : UART TX.
> +    P1                  : UART RX.
> +    P2                  : I2S SCK.
> +    P3                  : I2S SD.
> +    P4                  : I2S WS.
> +    P5                  : GPIO0 bias-pull-up input-disable.
> +    P6                  : GPIO1 drive-open-drain.
> +    P7                  : GPIO2 bias-pull-down input-enable.
> +    P8                  : GPIO3 bias-disable.
>  
>  Configuration
>  -------------
> diff --git a/include/dm/pinctrl.h b/include/dm/pinctrl.h
> index 36db47802c7..86f3d487413 100644
> --- a/include/dm/pinctrl.h
> +++ b/include/dm/pinctrl.h
> @@ -8,7 +8,7 @@
>  
>  #include <linux/errno.h>
>  
> -#define PINNAME_SIZE	10
> +#define PINNAME_SIZE	20
>  #define PINMUX_SIZE	90
>  
>  /**
> diff --git a/test/cmd/pinmux.c b/test/cmd/pinmux.c
> index 65974d03f88..d5f647e9710 100644
> --- a/test/cmd/pinmux.c
> +++ b/test/cmd/pinmux.c
> @@ -19,11 +19,11 @@ static int dm_test_cmd_pinmux_status_pinname(struct unit_test_state *uts)
>  
>  	/* Test that 'pinmux status <pinname>' displays the selected pin. */
>  	run_command("pinmux status a5", 0);
> -	ut_assert_nextlinen("a5        : gpio output .");
> +	ut_assert_nextlinen("a5                  : gpio output .");
>  	ut_assert_console_end();
>  
>  	run_command("pinmux status P7", 0);
> -	ut_assert_nextlinen("P7        : GPIO2 bias-pull-down input-enable.");
> +	ut_assert_nextlinen("P7                  : GPIO2 bias-pull-down input-enable.");
>  	ut_assert_console_end();
>  
>  	run_command("pinmux status P9", 0);
> diff --git a/test/py/tests/test_pinmux.py b/test/py/tests/test_pinmux.py
> index ee79e843341..1c8f890d30a 100644
> --- a/test/py/tests/test_pinmux.py
> +++ b/test/py/tests/test_pinmux.py
> @@ -24,19 +24,19 @@ def test_pinmux_status_all(ubman):
>      output = ubman.run_command('pinmux status -a')
>  
>      assert ('pinctrl-gpio:' in output)
> -    assert ('a5        : gpio output .' in output)
> -    assert ('a6        : gpio output .' in output)
> +    assert ('a5                  : gpio output .' in output)
> +    assert ('a6                  : gpio output .' in output)
>  
>      assert ('pinctrl:' in output)
> -    assert ('P0        : UART TX.' in output)
> -    assert ('P1        : UART RX.' in output)
> -    assert ('P2        : I2S SCK.' in output)
> -    assert ('P3        : I2S SD.' in output)
> -    assert ('P4        : I2S WS.' in output)
> -    assert ('P5        : GPIO0 bias-pull-up input-disable.' in output)
> -    assert ('P6        : GPIO1 drive-open-drain.' in output)
> -    assert ('P7        : GPIO2 bias-pull-down input-enable.' in output)
> -    assert ('P8        : GPIO3 bias-disable.' in output)
> +    assert ('P0                  : UART TX.' in output)
> +    assert ('P1                  : UART RX.' in output)
> +    assert ('P2                  : I2S SCK.' in output)
> +    assert ('P3                  : I2S SD.' in output)
> +    assert ('P4                  : I2S WS.' in output)
> +    assert ('P5                  : GPIO0 bias-pull-up input-disable.' in output)
> +    assert ('P6                  : GPIO1 drive-open-drain.' in output)
> +    assert ('P7                  : GPIO2 bias-pull-down input-enable.' in output)
> +    assert ('P8                  : GPIO3 bias-disable.' in output)
>  
>  @pytest.mark.buildconfigspec('cmd_pinmux')
>  @pytest.mark.boardspec('sandbox')
> @@ -74,12 +74,12 @@ def test_pinmux_status(ubman):
>      assert (not 'pinctrl-gpio:' in output)
>      assert (not 'pinctrl:' in output)
>  
> -    assert ('P0        : UART TX.' in output)
> -    assert ('P1        : UART RX.' in output)
> -    assert ('P2        : I2S SCK.' in output)
> -    assert ('P3        : I2S SD.' in output)
> -    assert ('P4        : I2S WS.' in output)
> -    assert ('P5        : GPIO0 bias-pull-up input-disable.' in output)
> -    assert ('P6        : GPIO1 drive-open-drain.' in output)
> -    assert ('P7        : GPIO2 bias-pull-down input-enable.' in output)
> -    assert ('P8        : GPIO3 bias-disable.' in output)
> +    assert ('P0                  : UART TX.' in output)
> +    assert ('P1                  : UART RX.' in output)
> +    assert ('P2                  : I2S SCK.' in output)
> +    assert ('P3                  : I2S SD.' in output)
> +    assert ('P4                  : I2S WS.' in output)
> +    assert ('P5                  : GPIO0 bias-pull-up input-disable.' in output)
> +    assert ('P6                  : GPIO1 drive-open-drain.' in output)
> +    assert ('P7                  : GPIO2 bias-pull-down input-enable.' in output)
> +    assert ('P8                  : GPIO3 bias-disable.' in output)


Hi Vincent

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
