Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806FD606A31F
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OBf/Y+PP;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=jjWP2GCb;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=jjWP2GCb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 465C781203;
	Thu, 24 Dec 2026 12:31:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SIzb--LGfb4F; Thu, 24 Dec 2026 12:31:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 45975811F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115513;
	b=N8moNGGXvuVYNcdC/1iEKMEZweKDobG2pFvkR5V9M+S6aE6JqPwUTbE1f9i5oGhrs7ff
	 L2ynoRPsErZXzMJwT9ugkkh/8of074VcxGrrF1eS/KW4HIxctW3WidcVCrJ9oW2KMG7k/
	 pnHkXae4lJGctpHcutiUt/EeNmpPuObVf1jdGq1ptXtoowiTKYEia7aBB+IGt44Kx+CWI
	 1r0LcfLtK06czNZ9z19VKvvrU6A/kQmag0J8WpEhGOvijgmpn1L2mkJQbO5SMVYnLHQ2n
	 AY33E9ka3YUdTAskYYe9qcWuZm8bKlrxoPL7zWuK+tpOBjVhVbhz2p40G1jnhefPGGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=3L+AlclM3f7G5D2wrypY15eHFF1S4k4kQ/oSJsmj104=;
	b=QELKLdU9kdyHrRfAIvaNd4U2BS0be3GqZBFWBP4mY6KvGhrUGwhtY/Q0jWo6ynY9fxu7
	 Lt6uQH3b0LBgdhEUZvXI3cGjetdqjQ4Hn+6/xSegZCScK58J9Zezfx6WT/yfTEuoueGXL
	 aTOHASYKs9dHfoxC24Afn9QKN8bCqdNtP1RU9vsSjynFYH9yaAnMdMLjvWm+HTxRhZsbz
	 SYahas66MUbMoDMzfzscIB3SxgfvZW9C1QpAubCW/kHDlyIc/g6b50pNH005k8j10NM//
	 9RFBH961y/NsOfrdldqM2EUGgoF+rJrkf1Yp33NrmCI5B/kpd0ZQLostzn+/uJMFUMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115513;
	bh=3L+AlclM3f7G5D2wrypY15eHFF1S4k4kQ/oSJsmj104=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OBf/Y+PPU1kPG/WqBhjVRYRG2ashOtGwzbupn99OZJBQWFz73jo/YP2NGHfeCODXJ
	 +Gai1SCNrHnHJH/wNJOv18R+M0v/nhs+hufcGxeZT9kyJqFLcIRRMyXKAggZFom3l4
	 M+08HwK/h9br1lDWtO6KqVwnEf9AtoanVuNo0q9gYBsCX8vz7flF4h4r/nkOyuct3V
	 nx+C8M90QYL8d498nnezcnpNL0MZCOCex1a1vBhuWV7s9Yl9WTTXsXSAHwII1lzvst
	 H+iPIYr+S16QkdMGy1VOqlm3m+vYOYCj6Fpacdpy8LgQUDceO6eUbs4taawPsfkpY/
	 5MvzSjqpWEvZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45975811F0;
	Thu, 24 Dec 2026 12:31:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 26CDD3C4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2383960B65
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id THSvd8VnOmWP for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:31:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 08CAD60689
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=jjWP2GCb; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=jjWP2GCb
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 08CAD60689
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3L+AlclM3f7G5D2wrypY15eHFF1S4k4kQ/oSJsmj104=;
 b=jjWP2GCb/XM66uEVW8rmg1u5lO4IdBj9BTVuhPVI3/e5yFyuJNMBTQeLpk2jRDeMd6NQm6nZWXxX9YWQ4kQReiQqdOVhhLX6hHmXhusyhr06bQrQa9v89J6rU/GAq4nBEgCuwsrvTGVWUUB9FZ0B3TIaS7rPg27Qhk9US5nGItk=
Received: from VI1PR09CA0101.eurprd09.prod.outlook.com (2603:10a6:803:78::24)
 by DB9PR08MB6410.eurprd08.prod.outlook.com (2603:10a6:10:262::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 12:31:35 +0000
Received: from ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
 (2603:10a6:803:78:cafe::64) by VI1PR09CA0101.outlook.office365.com
 (2603:10a6:803:78::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 24 Dec 2026 12:31:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6B6.mail.protection.outlook.com (10.167.241.69) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 12:31:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3L+AlclM3f7G5D2wrypY15eHFF1S4k4kQ/oSJsmj104=;
 b=jjWP2GCb/XM66uEVW8rmg1u5lO4IdBj9BTVuhPVI3/e5yFyuJNMBTQeLpk2jRDeMd6NQm6nZWXxX9YWQ4kQReiQqdOVhhLX6hHmXhusyhr06bQrQa9v89J6rU/GAq4nBEgCuwsrvTGVWUUB9FZ0B3TIaS7rPg27Qhk9US5nGItk=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS1PR08MB7585.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:31:02 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:31:02 +0000
Message-ID: <f0af0e1a-8013-4ea4-905c-2fbe699b4689@arm.com>
Date: Thu, 24 Dec 2026 13:31:01 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH next] net: lwip: wget: fix 0-byte summary and rate math
To: "William A. Kennington III" <william@wkennington.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>,
 David Lechner <dlechner@baylibre.com>, nd@arm.com
References: <20261212-lwip-wget-zero-byte-v1-1-ddd199f97c73@wkennington.com>
Content-Language: en-US
In-Reply-To: <20261212-lwip-wget-zero-byte-v1-1-ddd199f97c73@wkennington.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0078.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS1PR08MB7585:EE_|ZR1PEPF0000E6B6:EE_|DB9PR08MB6410:EE_
client-request-id: 7898b3d0-2bbb-4fc2-8974-b65f9f4761da
request-id: 89bffd75-88d8-45f3-3473-08df61b9c59a
X-MS-Office365-Filtering-Correlation-Id: 16ea387c-edf9-4c88-eaa5-08df61b9d92b
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|366016|261223233116899003|23010399003|1800799024|261102123227099003|261021121427099003|261021123027099003|10067099003|261009223027099003|11063799006|56012099006|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original: DOSHln9jys6ofMXve7EIZfxHW+cKC2KHaDoc+XyIlew2aKonJdU2Wi/11uiEhCtNxaqZKJkz711iIAIABuSKlab/YNxpPCvDtccc/Q/Upy7DcN/NIbm1zlWxtH35vCP6F9b5DCU8ye+y1iGk9PhDjC6Ie5q3puVP3br7QnBv6obbjKeww+hraB0a+vy/0VvIxnq5bVom6HruaxoyqhwAgM0zkoSdKMex/2foYirL0ZmloIUVBUFYwQvVo1f7pOJs41MUh0zifWnU+H7RYA9PL0vWG22WjKgnQnffnwaRV66/6AzydRiwNX2I9AgW4qL5kLvLGGpYlHMilitsYEG0tWF6ymu6r+iSbVbfp2dTsUAokGgmKgDy4FlLsc9sJjNiyEXxQdZT6IOcp2qH/IoR44/SXBhb5VURJqZNzN9HEPf1rCC0/3ybPVnipyub21SsO1FABkkgX89kAmGJ8I7+RUBCPp7Ba9xphEewOxkFgiFwt8yqi/dkF/BKOnPNKkXBVIVS/QPqlBBQ0tS4ZgkVyU9das9cxiDvGri1RIap80DDOqYd1K3wPkv4Plh2g4kNc4kxSZOnwpvFzAv8Jv0i/m4F/pD4aNJOU2ZTT+H12Wvcp7HIBWAQkm1oCElqiBZ4
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(261223233116899003)(23010399003)(1800799024)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: RT+CGzlfwv2uax9wWGnL1tHqD4Ike1C9RWubxOFnrCeBb7NBCi/sYG2h1VM4c0Ajncjkr0uspYV/xkiRXNjE8WsqCZdrfQ5gX20ti0KbaUvHDhtssBsYfO/o+N2dpo4T70ytJBzv8RNrN0AhUBRHpyuexVv+eFXjxa4LVPEpFdWmEmAD4Rd73OKk3/FNTbRuAlMwhtcovmx9gY6poo+bbDM6lSrrB9Ke3tqr8Tb1VTJ4b6n9K6rI+gkNMwekAEQEp0/or0zvsBoqo/jCb4AMrhts6olv3ANlag25c2teSpFTFRccwar4F5cEhdAFYTCdhkHa8eOpbcc9zDJiExSd/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7585
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 89bffd75-88d8-45f3-3473-08df61b9c59a
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|23010399003|82310400026|1800799024|261223233116899003|36860700016|376014|35042699022|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006|22082099003|10067099003|261009223027099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: b1EKAzlmpMzOo1ofM30WU1bFkTfI+7TiBgw+uKKjfK6PL2B1FVZq1Ab31Ez1ONTUpXruh0dEE3C1FyA9zqFvfVng1fgLsw5phD3ur0Fy+UDflSJVaItmjnQFQ7/SaJA64qxzfKnYpWg2pQjcatD4tFHBRnRxs+ZpObFEqfj2IMfNonAwBQF0xgRimcKd5Ll73dOx9yySQ5rv3iMMCBlSBTbezjbPMnPoJdxi5NAefO/O4Rt4lUGjRUN7ke+WAYSC8sG6nTSJiUqD2O2ZHVYl36AVr/AzlJwLmIrSMkTm01dFuWxYCLSZDIRBd0R/9uBCb+JmiPOULq/qD9KuKK6yRZSOAFegg/LouQ1ogczeewJpEuChUMBOCjA+nuGhjxysQhwYwpeZ2dlL/FRzGFQFaxirAEeRBNTg7AKAdIStGVxh8Luzyp4xMNn5Hz3oi9k3uedSw+4iDzkHx8YHyYNaHHoDtOrs1rgw4AQSpxkgFmklVUFwCGFkJjslw4QCu7lK6J0unHtdvYbxwswqLSua8SZkHvxrgsqWtvCA/wErPIWA4JsGrPKIgtsPqhvJHV6l3XVc4xOX8CgIVR0i3rXJALlYwwKVnVXSFUCl7qVIsHDUIP2y4kDPGyVmLWc7U52wxcMWGgEhONBA/bCZ6QtCHpuwU7bAuIYpb/xEGJVh/jw=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(23010399003)(82310400026)(1800799024)(261223233116899003)(36860700016)(376014)(35042699022)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006)(22082099003)(10067099003)(261009223027099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7NiWxGdLAP8eq3pJeVXyJvlH9xETlkV7kZsH8ssmFl+N9cX5im6CGtsX4Mx1IkU/l2jkWP7/TJF/XhzOOXK+hsv3FKtqUWQ7CS7/CCtYzCSSVPaEUk7He3/yPeBMvkhgxqho65z2yOv69Z3MPPAPAX4lUcpzQy/8+SlTr628EhpZFQgsPa7feumftpM5JyH7fs4l5UDMl5BPvXrsHgBw1AVw5NWP0xH3fBKck7n6uePAxvLxFgbxoS3gzc7Tjk4Bs6zD+hDKyatGy+/cnUUc9LEhRJ9xQNa/oC/y/tTKlA37KFl1572kScSNN+W3Viwc4O4X4/P5JS/myeNWK3IoPyw6yZA0SmHCBS1bksmOfhyo+yZUZ2QIgDk8+Hf8DUQVC/jcsIt+JzFzGkoQ5sl8IyA0Es6zmqQNnBiGNeUOfclpw5fVf3HVeDXerWDp45KI
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:31:34.8800 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16ea387c-edf9-4c88-eaa5-08df61b9d92b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB6410
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> A 0-byte HTTP reply never triggers httpc_recv_cb(), leaving start_time at
> 0 and causing httpc_result_cb() to print total boot uptime and pad the
> progress bar to 49 hash marks. Skip padding when content_len is 0, default
> elapsed to 1 ms when start_time is unset, and switch div_u64() to
> div64_u64() so a 64-bit elapsed divisor is not truncated.
>
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  net/lwip/wget.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] net: lwip: wget: fix 0-byte summary and rate math
      commit: 1c2147ae721844a2d531f8b130684c08baf55364

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
