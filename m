Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC7D606A320
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ksdiAUjj;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=PiM5omi9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=PiM5omi9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E101881235;
	Thu, 24 Dec 2026 12:35:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7O6dYeRp4s46; Thu, 24 Dec 2026 12:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0530D8122C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115704;
	b=JNCrq6W7zfH3aNvtPSfEdU+WX4Z7IxxrEpiG5kP3PyqMnI4ABUMZi4xQWQkT3d38vkz7
	 eJ9l7VAkIOIVLrwf3H0CGvFlvMV4W1iXRX9kL7UD7IsERB6fQWtZ+4pOM/BAueL/4UgnC
	 m0rJEULh8Hm2GmLNMBU7fWM/VdmQ4pLrCSmNHhpR+RIsHER1fkjgum7/DPewvgPi3+lfv
	 h04jGZm5D219gyS7xEu53ROGAWqdmqC4rxHSECGj4/Yw8qR0A8e5MYCjKf78/aM0voIwY
	 JkFqfOY4koIsJ7JUNrX6sD+K/j5Dbl9GOrX5OreAznWbK365a6oT9Ti6RAQ6FVvT8+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=WmVTGgQ2300GhLaFBJWLBfe9+VkKMzrpl4bveNf3qek=;
	b=epkRujJ036e5r30eT7yRzYKx0HEx1L3CRW3MXwA7ZMLHWTG6dDz22yvm78ojdPC7U/cn
	 ZdO0fHkdUUK1HOjs1mfEtWCEvp/NWVK64zsPcjR45188kLfP7GXkXryG7hmTi03iVBJnV
	 Y2gEsG6vp5z/h+Qvs9yyJNtCIWEneknHTWrHD5G0VVmu2gXq+8ZLVAh4g8fwuXD6xoz3M
	 1V+jJxfCPlj6NgAyFs97uw+e+Z3r24LQ2POm4ROnx10oFDuYlUEoJYsErrK1G4M80P93y
	 z26dqxM54+GI+mUfxku1MIPeowQikbMqk1+H1tca9RLucMp6GyQzUIDo40kmOIz9/Iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115704;
	bh=WmVTGgQ2300GhLaFBJWLBfe9+VkKMzrpl4bveNf3qek=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ksdiAUjjf6ix+96UOY7JGOOD541Bzk+/MNHNc306caAqcmvp84i1zpbiP73Dw/YFK
	 dZHIp8PgbbtcWhpUt9/k0TvfnUM0u2qStkkhvyRPM1jQknGwSP2q1/OOpJZ0MalISt
	 py5wZ/3JfuDVNHgdh6ST3oBIYgQGKofhAzM1iMY8X9mGyfOlbFZwWKhkDWuopEsCHW
	 6IkmBqr/oeSaCC53Xd9M/wrOuMQN7HQEdYoh4aRx3Z7x7IoqDFZsPV//TfJ54R1GVy
	 X8XlVEcMWd3WC7lBJxTgwR3IdGvUvgHAq/JcocGuao9ChzLKUvhX3TOR/vb67tnRJz
	 xGRnJ12KZQwfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0530D8122C;
	Thu, 24 Dec 2026 12:35:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6ED71A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:35:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CC17F40D10
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:35:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4RlAgv9DnKhE for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:35:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 60C2040C70
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=PiM5omi9; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=PiM5omi9
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 60C2040C70
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:35:00 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id A4A41847DD; Thu, 24 Dec 2026 13:34:58 +0100 (CET)
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id B7FA98056B
 for <u-boot@lists.denx.de>; Thu, 24 Dec 2026 13:34:44 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=arm.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=Jerome.Forissier@arm.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WmVTGgQ2300GhLaFBJWLBfe9+VkKMzrpl4bveNf3qek=;
 b=PiM5omi9M15AZEcsVhbQD7u8fkjYd2rtNuLQPve87fmo+8E2UupmJpKe57etw58tr5i0ACdfE+pkYunEyTsYK2flnVehDKcI6A8jfWt1cwIz2aYZZBmNfQCS6mPI8IQB6agBnPJVg6FUW19dpV/QStrIt4WeV8ZO8TlToDocUhQ=
Received: from AM0PR10CA0017.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17c::27)
 by PA6PR08MB10622.eurprd08.prod.outlook.com (2603:10a6:102:3cd::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 12:34:41 +0000
Received: from MI3PEPF00008559.eurprd05.prod.outlook.com
 (2603:10a6:208:17c:cafe::55) by AM0PR10CA0017.outlook.office365.com
 (2603:10a6:208:17c::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Thu,
 24 Dec 2026 12:34:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008559.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 12:34:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WmVTGgQ2300GhLaFBJWLBfe9+VkKMzrpl4bveNf3qek=;
 b=PiM5omi9M15AZEcsVhbQD7u8fkjYd2rtNuLQPve87fmo+8E2UupmJpKe57etw58tr5i0ACdfE+pkYunEyTsYK2flnVehDKcI6A8jfWt1cwIz2aYZZBmNfQCS6mPI8IQB6agBnPJVg6FUW19dpV/QStrIt4WeV8ZO8TlToDocUhQ=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS2PR08MB10225.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:31:39 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:31:39 +0000
Message-ID: <08f80133-479a-4db3-8009-51e886316f55@arm.com>
Date: Thu, 24 Dec 2026 13:31:39 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 2/2] phy: davicom: dm9161: select RMII mode from phy
 interface
To: Du Huanpeng <sgdfkk@163.com>
Cc: u-boot@lists.denx.de, Tom Rini <trini@konsulko.com>,
 Du Huanpeng <u74147@gmail.com>, nd@arm.com
References: <20261211075346.1954770-1-sgdfkk@163.com>
 <20261211075346.1954770-2-sgdfkk@163.com>
Content-Language: en-US
In-Reply-To: <20261211075346.1954770-2-sgdfkk@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0088.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::13) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS2PR08MB10225:EE_|MI3PEPF00008559:EE_|PA6PR08MB10622:EE_
client-request-id: a3b63c70-50c1-4540-826a-e0394f95b854
request-id: 2ce2c9dd-8920-4eb1-2c69-08df61b9dbf3
X-MS-Office365-Filtering-Correlation-Id: 73b96937-37b7-492f-0847-08df61ba47ed
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|261223233116899003|261028144727099003|261009223027099003|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|261022075727099003|261022105027099003|4143699003|11063799006|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info-Original: +H8lfdhFpWsE10fjkmW7L1gEXu1oLx+rTt4uALSLWAHJbNthyHpdkbUv4uEZn37tzlqohEIJRyWElK89cEYKPagVClVMVNB+pg8PjKLLfeEOq5OBN8OBEBYeWIHDuMHZZ1umNaAeQehmpcu5ecF14Gd5jP+i23PPrYnA7mcq+bivPL7n7e2HoZX3MthFeLCURAyMHUpZNgHwtgtCczX1HFxGIyEo/6Pf6IUZHwghOxoIJItYxIqOjamChid3bj2OrZIcFm6hR/HKHikE/ZAgo1cHdvcxdHC9JQng3JrR/Z9ETFRyDSIdMRg+H/dW+X4WcaKrRJcOpv/sQH+wnOE8eWIxTC8E4AO5gTARkQxW5OWtNJnX0wgF5GkjX3Dfdo84jmmj3IOFbYi1m6dfnnzhWSZ+jAATpVN61KJ3OhWeTwM3Hht1KDE6M7zo0vz9yCRG96fC95EtJhyQBpzaBvqfQ7kHXlcWSMoWh3uHSd4fzcCC/TnXMKTImk+z2ochqTe0ky+/S6kSYNAAn8tF+boWz2hrHMvyoj83HMFrj8X9RlMKysCWF3AERCXFgbHZDvHODRTnTAb1/kaxzzYLKEeicnt+AD5fCzSsGYtVahf1Yd0Jd4or8mBdrEUtNsKR9GP+
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261223233116899003)(261028144727099003)(261009223027099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(4143699003)(11063799006)(261026140227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: iMt0Z/EWWYDM78a7eXCRsOm/Y2/Ne19+iaKYAzAPieq/BGGk+SdgKbl51hMu+DWkfrUGS/X5cw5bgGKdx/UliCN3gnLdQwhntANUDpRn5fow7/HYWDosMwVXlLLxOCGW5RtVDTnO3Kb1ghiiaDHAuiMS6KsV5TO1boGZ/HGwWr4tkzpCtGYHpBe9Vb7JVRT9sFgwdZu8UTy3KPj+H/JOWSaN2U4ANsgs5XBWSNE5wOxuA0BhHEZtfif99ICPdouvXmAB3sRRvDpyBGSAYww/3ki8tmcz6rtaQO4RJp8fn1UldB2XJvzmwkS6/7qj7IdzGXF855kUi22si++0ycS29g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB10225
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008559.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 2ce2c9dd-8920-4eb1-2c69-08df61b9dbf3
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|14060799003|35042699022|261223233116899003|23010399003|10067099003|22082099003|18002099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261022075727099003|4143699003|11063799006|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 1KZ/lfVVafg1jrK3cf7WSUqayTg1oZKO8LShYltaDSXUS7T0YCPTvBfYZdQYrHfHVJT7vqG2FVHlRjpgpcbfZnE2+liEI4xVuGZOhg9iU3f1ySbz496lUjLTUVawohU740BWYMveBykjapWJ0l52Hl/Ql6JjV/UnLBYTVNtiGr99rvm59zIUbJkuZ9wqZR3akwXCKzNmjMFKocMVXIqWK1xuCbwzuqbXJC0h4L/3L/DCAFuwrG+dZ4ftfg5+SUJl2TL9XaypQqdJ0LC4M76ckyvoW0ZOfwate+TG/H4D7nMpnqC6GWsLPCHkwRCgCazFvZ1Sdk4esv+DFTV57JrfREtnKS2ragByl96oDnnLjAjH3IjdXzMufxTQwiY7CitQPaqTCwdlJIb4aqTK59xHDUmv25+6UorS8jzmY9eIqajLEEdUJT6vy0wb9TDgYxMtQctxCPfu9BD/+gAesQxXdUrNIzaI8ckYlbn3j+EiyD7ENOTw4bOGsSWu56aMcm9LfTW7hUboaplygiW8rO2s2SUA0HaHfffoeoH0wvrJeUe+nuldiYsdU/M19op9GgRm+Sa4jYCP8JOB28h/4qw31elJfXgLoFrJXLrO7LeTbHzdYb6nFFQ5jEFBJ+CkL30KGkN0IMAwdFrp5HoXT5f7Cg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(14060799003)(35042699022)(261223233116899003)(23010399003)(10067099003)(22082099003)(18002099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261022075727099003)(4143699003)(11063799006)(56012099006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: a2T2zdkdsdfeGj25gslPr7geP3JCUlTkCAekeI82zoB9ELBDGXJUqYevbhfMUJDEWqf3C5Y4ngykh0HjHrL4A/NxwSfTjariSlgHBgUtWdyUAmXDCyfO3jIoQdtY43mGUW/Sdv9QkR2Dxh5ZwRcfMYf3cGKL+HSCUc/0svq/a1gdmamkM749f1eybiaMZN6qxch0n5lDfhzwfy1vgd77GxnM5PVZQYgfc+iStxUiu12X6/LqvvAStJ1bNF4wMUIu0jaWa3GAdu+2EQUHuy6xbXOpCWe/g/LLcKiwFLzs+lvd5gFpf1KU9c60/ga4o/+0xFNv3XemvvQU+KwaDNxlMSVu1EebU5de2GBlcazW0cavlCokQEXfvzI2KF5BJhvMA1jnkbZabzRLXRWOuzuteCnSbLIZzS/XzA6qPw1E5XJHeW6uNjwgH8fUrx37iPOU
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:34:40.6639 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 73b96937-37b7-492f-0847-08df61ba47ed
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008559.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR08MB10622
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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

> From: Du Huanpeng <u74147@gmail.com>
>
> Follow the Linux davicom PHY driver: program DM9161 SCR (register 0x10)
> bit 8 according to the PHY interface mode. The driver previously wrote
> SCR_INIT (0x0610) unconditionally, which leaves RMII disabled.
>
> Select RMII when the interface is RMII and keep RMII disabled for MII,
> returning -EINVAL for unsupported modes, matching Linux behavior. This
> is a generic PHY driver fix (not specific to a particular board).
>
> Tested on Smartloong-1C (LS1C300B, DM9161C, RMII mode, 10 Mbps).
>
> Signed-off-by: Du Huanpeng <u74147@gmail.com>
> ---
>  drivers/net/phy/davicom.c | 33 ++++++++++++++++++++++++++-------
>  1 file changed, 26 insertions(+), 7 deletions(-)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[2/2] phy: davicom: dm9161: select RMII mode from phy interface
      commit: 78ccb5d7fb6b93d02e54e96e201d0c75d46d085d

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
