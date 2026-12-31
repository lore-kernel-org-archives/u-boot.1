Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB59606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qK51FkGm;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=EYzdofpV;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=EYzdofpV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D69B580BA6;
	Thu, 31 Dec 2026 14:13:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0N357DfM2GVU; Thu, 31 Dec 2026 14:13:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 20B1880BA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798726393;
	b=XXZnLRO0zFFyI59s4gQw25InSZEjP1wXb++eNq6+2rwD4P/C5Sa4YXkkbCaEBI6jW9iq
	 t7zCDHlzjLUR3WJ0zpmVmuqTvwZjADOMQyjEcj2m+oFL2i5V60o7OPcL50b8OLiMTwK/o
	 RRg9L5hFNHZkryMSZ6kF4WZxGXg6GupNCt7x1W31oPSy8WL55un22HfZc4ZmBBwvSLjLk
	 R7IhynYQgx8MQrPl+iISOTOGPneDwPnIwdU6Lvy3ECWyICkv3xtQXdtnKGEgOVip+fRqB
	 6txeMpZk/1cvP5l4XLE/5yWYbrVjdNR4c3AvepcguMu2IQ5KPpLZQe34Y2N//YkBa8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798726393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 NoDisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=4zzXir04Qp+ZN3uzwWuY7sqPxKlcxRy9XUS6mU6cc78=;
	b=cNoixiSEzq9rIWCJVwmly8/MkuHCD3GwyLLBGlvBF1Kf4e+FWEHdz3amfibzLe88k8D3
	 OsUBdmIiwcp260QlGM97RXHbOhmTrOlYpLV/09W9qNSxCd+98vZB2VyowG7DWY39WX0sX
	 IFv2HKly6NgyxkmivphmmyPRG651PHdiwVo7DL06weyuA5w8q9AljaXvatYZv5CDAG4y4
	 OBF2V7zbQAKdSIP02D01q76YoCjopIDPkTMUvgy5aBR8kKK++0oZJHMNpOTo8twMlTALS
	 sPkkoyXRJWndkIm04zcRzoKs2mC2GuSsbTf+9j4k4Xsp/+9MuMcukiSZLP3LZX4TW7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=EYzdofpV;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=EYzdofpV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798726393;
	bh=4zzXir04Qp+ZN3uzwWuY7sqPxKlcxRy9XUS6mU6cc78=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qK51FkGm3jAgsUe0QgSCSknaWEzpMhCZWjcYGaeX25VvAWFKy9awVFs3nQCfXjg4/
	 gfIpqZ4ZbOl3aQwBkvN8vxG/4Bh0mREAwvzyp2xj8/sPRQcxfdtjMTbq5LD5eavSqf
	 GSR2RFiB+QREHAxdV0aM19yEgSFkTZ1++nDY6qA7IMEbznqafUvRkSf4AYzJx/OQ2s
	 LH1e6HUvO6sSW2fmajWeUOWqCKjJqYfzwRAe9A0f/o7+tLMRtcXE2gbkmQ5XhLKRxp
	 M/DbGjLRfKVvX+H64wt2uwFsm7d8LFFnyGzMX2dTVXs2VRJ3ODOHeKJ5mAdo7ac2Yj
	 E3Jg9Hah7DuZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20B1880BA9;
	Thu, 31 Dec 2026 14:13:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BEC49E2E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:13:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AFED780BA9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:13:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qmYQcFRZzq74 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:13:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AC35380BA6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=EYzdofpV; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=EYzdofpV
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC35380BA6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4zzXir04Qp+ZN3uzwWuY7sqPxKlcxRy9XUS6mU6cc78=;
 b=EYzdofpVmsvtS1OXRICmEdaMBa3/WCq4M/l87eqNtM//GwRXRXYXsvNbwfisjS3OF20Lavi0crc3CCLSy/g6xs6efJsjWI1Ftc5JhZ7ogzqm7duTXldTXqTB62xEeNrJREHAs1GCNLXkitQHcruNtvbFUdUpjzp2rRLn7IW8NGI=
Received: from OS6P279CA0073.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3f::9) by
 ZR6PR08MB672487.eurprd08.prod.outlook.com (2603:10a6:910:dd::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 14:13:02 +0000
Received: from CPH1EPF0000052E.eurprd05.prod.outlook.com
 (2603:10a6:e10:3f:cafe::9) by OS6P279CA0073.outlook.office365.com
 (2603:10a6:e10:3f::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 14:13:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF0000052E.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9
 via Frontend Transport; Thu, 31 Dec 2026 14:13:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4zzXir04Qp+ZN3uzwWuY7sqPxKlcxRy9XUS6mU6cc78=;
 b=EYzdofpVmsvtS1OXRICmEdaMBa3/WCq4M/l87eqNtM//GwRXRXYXsvNbwfisjS3OF20Lavi0crc3CCLSy/g6xs6efJsjWI1Ftc5JhZ7ogzqm7duTXldTXqTB62xEeNrJREHAs1GCNLXkitQHcruNtvbFUdUpjzp2rRLn7IW8NGI=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS1PR08MB7403.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 31 Dec 2026 14:12:28 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 14:12:28 +0000
Message-ID: <04a2de3c-4f8b-4f30-ab77-a27f2b5d0d26@arm.com>
Date: Thu, 31 Dec 2026 15:12:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] net: nfs: Remove nfs_send() calls from nfs_pkt_recv()
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-2-marek.vasut+renesas@mailbox.org>
 <d4a02543-aaf9-4003-911a-a3bdf7ad0b22@arm.com>
 <1265c42e-f08f-494e-a601-a3a5898ff740@mailbox.org>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <1265c42e-f08f-494e-a601-a3a5898ff740@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0071.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2de::15) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS1PR08MB7403:EE_|CPH1EPF0000052E:EE_|ZR6PR08MB672487:EE_
client-request-id: c9a493ba-10a3-4e04-8b81-a4413c04f43c
request-id: 52016639-260b-4f68-e50c-08df674819dd
X-MS-Office365-Filtering-Correlation-Id: 2f0dd185-da1e-4105-562b-08df67482e10
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: +3vqBV3ovqNXs1hyddX9ZFDxxGvopLo7Ywa/sWbV59CDWigjT3FdVhhrX7ZngtgeubDH9zl8RghgZTPjrLpoPwcRr2ET3f0vdP16nyfFRnOHuvHej/pk6vG/hhiMQokPt5McS+GxFHX8u6kXjKyCKsHbh3L20l53w7KPpUYYLtyHzPQZ56h6Otw6F5OggquCYAhb9jl4VcggptS7SaqsfxIue3rfKHmohWEuUabMooLQq75ma0d8g46cN9sPDZucZnrLDtQ0a+DKSCj3VELPt+Bzr+E3AP0HIj9z3rN9zyVXonMCU9I2fzNSvkLWhsAPpysQcmSSj8NP8MWMaOFVNBC66yneowVwIB/hjrh4HER051Hk8wEQX7+e58ZfDaZuHQFC6ulsqJNOL4JfEwYInnn0qXFamgsh40Pd0jNdMDChrX+BsB+k5UTtbIbLp5wKuKT1QnbRhmIhU1pmqSfMu5XEF5RSaPWTZ0qBmlhIbS5s94VBXFZXLDa3EK5JkgXosB1Ne43h25qygBBDzdg0dc44Qfwulrn7mnQxtdMS3GKO97H4JzvimYj09q+eA4mNKBdv2UqLQ+uiZmNXOgbKeTuCw3cKXHErwEXsjsibly5ggQI+bFHKxvozOQvLYOI6Gx08/J+pih7oNrrgL/5OaD0bP77FiXdIqqj+nZbX9rw=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: aYucHR6BXV38E81Fxn7V2o65RkkN8Q0CzpVFOxZyfb4FBALtNLa4UTpKprfWBv5FtRaNS36/ypRp+6a67BauPaNutG8VMXVJ8Er9LcjPVpvfQCGTTeIVz+BmwHyVaFXcbbpJ7lG47+lDW60hzYGb4qLd5uev1+YyeyDRMFoCDSjMIn6+MGOHpHSavBTZKRYD093VLc4WzO/17PQ5Cvm5PzQrkA0wIpuEhJlN9VVEa6X+BPRfLQl6WAshjFnkBgD4dmen9ac4W8un8F31CVKGl5bLRySsmmRzl9PrWiEdvIwCWcCHYLLTwG0uUujT7BMl8oylybBzrZcQisEscTSIFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7403
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF0000052E.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 52016639-260b-4f68-e50c-08df674819dd
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|35042699022|82310400026|261223233116899003|36860700016|14060799003|23010399003|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: B+aihzTod4dJeqn+tsb6SUDAABe2+x/hwdR11r3YIDHRjGb6y0uwUWSksJI3js1SSbEhkpPpHTXOwgf1OOX7EinLAVwukTZFYd3S0Aykt2r3tuRapHJlufWMwx4Hh8Zup94NdWy9cdOYZc3s7k64Mw9y75HhmgUAcoljy/9rqOvTzbztJ7gRp+16ruLnl/JV2LVdBhRSUfLBOIHBzitb26CTIuEANOdxDK+jZzLnoJQIQNZIUZaDtCdfLlIpih3J1RbKXYJouoXcoQSbnBvwgd+nhJ3CWc1+WAucXhFLMg1qHtsGjSbeOEiVnCo8e7ZdefySDWMqpFQWM83wJEMpW5G+M2Dhlinpb1ZKWXx9OSVzVFPVnC/lhy/tLDx1AfKrr7r/2djsjp2Uu6Tw3yVSNLrsl7Psa/F0jpn7hQK7oIZb0J/CL3xT0eVVjvif5W93y2V4TvgCnhZB+znt5BhGjB8hxSYga5a8r897REUo6jHbe/FmeDjCgcZfkvWPLci9Y1sesorKUdPwko2I2k0dnOO+hauU3TS0uLk5pFcaDqeN2PFLaH8ta93f7U45jQJAjuoN2f6wO0eKj0MmeVm6ruG+0pEB7IOEt3tqHj8n0PkN8oWYg1t1kzd3rnuSDPp6CUW2OJ9XgEpHlUeNaWE7yd+F3zi0VP+OXnkhlJ0G9oUZ+DHc4nJgJKIfsI1UmWelA0DC4MWketLVcxLIQLHNwA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(35042699022)(82310400026)(261223233116899003)(36860700016)(14060799003)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wmvtBo68lYmx6EzfFRlN+2w7a1q1qKPwuhOs0hHopL80RkpD5zP6gPcOsl9HAkgQg9ELp6HO89RB10qqyov2CtFkCUoTZ9aU03vh/dS+WUZHPODXtX/p/4YY/Ur958elKoayk62PVry6jqnQQor27vMqs8XR27dilaGkRAcTdB3pfboXVbdrzHy0LPIYvR5lDDe+efrStYXCHruY+DxMwe5XbcRnt+td1GkzSIEJdReglbFeE9MItjSuP7KhETFLzSiBwNbstroh7hFpyWJ8ufewUS3IzTJm3lCAoXlBpxpcZeLWxSkn3/pPd6eoJ5LDiUm/1hbLRdVDEEHz5nvnPSZ7bm/iyiuJjaNqb0AyGt/Tu6GO4HzP0CYLTkbVP+Pg78V6y9JIpx9Crg9URCMjLZVrH8mdB2MJLi3gzKCJO0wjbKQU3uN9rJ8C4iQtXSaJ
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:13:01.6541 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f0dd185-da1e-4105-562b-08df67482e10
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000052E.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR08MB672487
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 31/12/2026 14:59, Marek Vasut wrote:
> On 12/31/26 10:37 AM, Jerome Forissier wrote:
>> Hi Marek,
> 
> Hello Jerome,
> 
>> On Sat, 21 Nov 2026 at 18:01, Marek Vasut wrote:
>>> +int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
>>>   {
>>> +    int local_state = nfs_state;
>>>       int rlen;
>>>       int reply;
>>>   +    if (nfs_state == STATE_UMOUNT_RETRY_REQ)
>>> +        nfs_state = STATE_UMOUNT_REQ;
>>
>> This loses the retry state before the packet is validated.
> 
> I don't understand, can you please elaborate on this ?
> 
> Thank you.

STATE_UMOUNT_RETRY_REQ means that the unmount request was sent as part
of the NFS-version fallback and that, after a valid unmount reply, the
client must restart at STATE_PRCLOOKUP_PROG_MOUNT_REQ.

However, the code changes nfs_state to STATE_UMOUNT_REQ before
nfs_umountall_reply() has validated the packet. If that function
returns -NFS_RPC_DROP for whatever reason, the function returns with
the retry state already lost. When the real unmount reply arrives
later, it is handled as a normal final unmount, so the version fallback
is not performed.

I think both states should be handled by the same switch block, while
preserving the state until a valid reply is received, for example:

      case STATE_UMOUNT_RETRY_REQ:
      case STATE_UMOUNT_REQ:
              reply = nfs_umountall_reply(pkt, len);
              if (reply == -NFS_RPC_DROP)
                      return 0;

              if (reply == -NFS_RPC_ERR) {
                      debug("*** ERROR: Cannot umount\n");
                      net_set_state(NETLOOP_FAIL);
                      return 0;
              }

              if (nfs_state == STATE_UMOUNT_RETRY_REQ) {
                      nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
                      return 1;
              }
              puts("\ndone\n");
              net_set_state(nfs_download_state);
              return 0;

This also removes the need for local_state and the state change before
the switch.

Example of a failing sequence:

NFS server -> U-Boot: LOOKUP reply: program/version mismatch
// state = STATE_UMOUNT_RETRY_REQ

U-Boot -> NFS server: UMOUNT request

NFS server -> U-Boot: Unrelated or stale RPC packet
// state changed to STATE_UMOUNT_REQ before validation
// nfs_umountall_reply() returns -NFS_RPC_DROP
// retry state has been lost

NFS server -> U-Boot: Valid UMOUNT reply
// processed in STATE_UMOUNT_REQ
// treated as a final unmount
// version fallback is not started

With the suggested fix:

NFS server -> U-Boot: LOOKUP reply: program/version mismatch
// state = STATE_UMOUNT_RETRY_REQ

U-Boot -> NFS server: UMOUNT request

NFS server -> U-Boot: Unrelated or stale RPC packet
// nfs_umountall_reply() returns -NFS_RPC_DROP
// state remains STATE_UMOUNT_RETRY_REQ

NFS server -> U-Boot: Valid UMOUNT reply
// reply is validated
// state = STATE_PRCLOOKUP_PROG_MOUNT_REQ

U-Boot -> NFS server: Portmapper request for fallback NFS version

Thanks,
-- 
Jerome
