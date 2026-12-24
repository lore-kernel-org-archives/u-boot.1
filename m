Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B67606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DMMABeKO;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gE5jSYkY;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gE5jSYkY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 26018811F9;
	Thu, 24 Dec 2026 12:31:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9hDcUR4YfxRz; Thu, 24 Dec 2026 12:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E0BBE811EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115485;
	b=o78xtGmWe5Oay1ygB3hx6OEEa1oxhALJ7paJUT2OsNyy6atZkhOCpwJwuxAFd8DHBNDW
	 IQEot7cGNquDv2/PAI5rV9QmibZ2DlD3MW9+WIgoBpwTPaV/lJ/D7rhRp5N/josyFlcyI
	 qwnqTYzfDQeqrQB41v3V65fwXF7/EJlvai8vL49r0K86pVThUPW7LMIzWzPrM7VO8oBBw
	 iUGOc0E1iHthHU5OCtih+i4snVu5jXfedOfxQI+jZmMhwPa9lhmRXKir10Wee06SW2Bgp
	 u3jmNpSJYEVub8vX5iirMxZv5QflWKyt0rEIl+ses9wf+ilUN3OysfF+XRH9BxMYfgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L+w8N7tu7A7DSAzeAiSwc1fAUnGwnJGu4YCM26tNKHk=;
	b=UIf1hrHKGk1M7QIEOgB4n94aJe9oKEgYSF1nDk81Q9J4umYdAbpua44vmvBZfxsL3sPw
	 J1FrHT5TSsPkq35eZyr55j+0t+S3UV62o4aV/Ch8XAhr2WxbSTzd+mjcBEYBfW/7ajNIr
	 o0jnWxRUNfGv+XS4GzEXXJ7nJPTENNGwD6mPS6aGO6XaZyhe2hoHDgMZ1CPzkZtMPyzks
	 RRIyqyjFwoxGeCBAKes8Ims0x8W0xlJqA2UsRYXAPpumqux9HRhPl0eP9fEiaeC6opX+m
	 Ph7MaoFkemyrzkIWxRZMdiGHhl15t+FB2+0qxFHHEMUzcLolPo0T8pXUoPLQz2Mcv5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115485;
	bh=L+w8N7tu7A7DSAzeAiSwc1fAUnGwnJGu4YCM26tNKHk=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DMMABeKOAyX0aqLguq3J5p+p98DXkq0bSo/5Rxck83QM13tYD9InwhO9B6pNqbe7V
	 IjPR0mcwnKFXV6bM3nGqIEZcA4sO4WVitR6Hq4ShqqdTU6e97h+86Hy2FBqTMzKNXa
	 LyZpF9zpnbiidKGy5Z38l7G+W9px8YbQWQL0i4lzZoL1651QBY1P/8G4g4V0Ij4EKd
	 dTagAuGdEdOr0TE8CuzOM03yH0xTpn3i3a10z6oBrO9vj4X8Pbohjq74IA9TVp/+lC
	 F7B3D9TUPRmeOoyIr91qIV4CuJlASKSjYEjv7vM/i9i4EubyIeotolUKzo/Ia19H6M
	 HD2IeY7yJLfrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0BBE811EA;
	Thu, 24 Dec 2026 12:31:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DA34F1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CBBF9405E6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MCWygMNUzEOs for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:31:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 05607400A6
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=gE5jSYkY; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=gE5jSYkY
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 05607400A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L+w8N7tu7A7DSAzeAiSwc1fAUnGwnJGu4YCM26tNKHk=;
 b=gE5jSYkYafatkN4GO18CSVplB0C/WMZL1B5UwlLXFcgnfak7RITJRf5AO4WvaW//C84gx7RW0A4Puroent0J/f6OJfEnqheayJGrQ/x8Acdhte/kk1pidvb3sUrIOfTTVb0oh30M4oL2awwSVnZdp8txXFB/ZBIzcZZtd3GUuvw=
Received: from MI1P293CA0022.ITAP293.PROD.OUTLOOK.COM (2603:10a6:290:3::19) by
 AS2PR08MB9024.eurprd08.prod.outlook.com (2603:10a6:20b:5fe::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 12:31:14 +0000
Received: from MI3PEPF00008497.eurprd03.prod.outlook.com
 (2603:10a6:290:3:cafe::81) by MI1P293CA0022.outlook.office365.com
 (2603:10a6:290:3::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:31:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008497.mail.protection.outlook.com (10.167.240.182) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Thu, 24 Dec 2026 12:31:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L+w8N7tu7A7DSAzeAiSwc1fAUnGwnJGu4YCM26tNKHk=;
 b=gE5jSYkYafatkN4GO18CSVplB0C/WMZL1B5UwlLXFcgnfak7RITJRf5AO4WvaW//C84gx7RW0A4Puroent0J/f6OJfEnqheayJGrQ/x8Acdhte/kk1pidvb3sUrIOfTTVb0oh30M4oL2awwSVnZdp8txXFB/ZBIzcZZtd3GUuvw=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAXPR08MB6557.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:30:40 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:30:40 +0000
Message-ID: <8b8d4264-9ba0-4110-b324-e919082e5284@arm.com>
Date: Thu, 24 Dec 2026 13:30:39 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: [GIT PULL] Please pull net-next-20261224 into next
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0088.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::13) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAXPR08MB6557:EE_|MI3PEPF00008497:EE_|AS2PR08MB9024:EE_
client-request-id: 0d66b290-d193-413f-9ceb-02782d04fdf5
request-id: c27c6b5b-1778-4fef-3550-08df61b9b882
X-MS-Office365-Filtering-Correlation-Id: f653d16f-2d6a-4225-a9cc-08df61b9ccc4
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|1800799024|23010399003|56012099006|11063799006|3023799007|18002099003|261026135527099003|261022105027099003|261028144727099003|261026130827099003|261026140227099003|261102123227099003|261026121527099003|261021133027099003|261021130227099003|261022075727099003|261022115727099003|261021123027099003|261022113327099003|261021135927099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: ofdfys6Lm3HeEEuAdEyf7Jz0GJ+JSWSz48fHE6somHY0IFc5JyriMWo7kJ7W77/E+FHIsoD/0nlR/U8w6KSokreOArLqWBh/LopTFZ88onYL6oUcaEWW91CMCxNiuDa5Kv1HXBzqjOX/Y1uxlTrOhZp3Yu5890JY4mSJHW6sWhCitW2IoAxG7ABu8FPpiBwb5c590bFGmKhGx0KywJEP7a2p659YG5olLJaZYb0QJ7Yr88oHX7PmE4htU9EesXnPs2PecPInCu4OysC9+UmxqVuQS1+0gF9NX2zyWph0rZCASLR3lVKtBPWf5OWdwy/Vj4CMIppVCg+6uiK4Ry0vUya3aoJaPZ9P9C25qHI5NzmsKMQbjzqTRUH2CjvmRusE2yeX/WzsosWbekyw6+RdaTVwsZdCew8JJ79cpAA2GUkmNZbwsYUnMhPNe8beQy65eJCLX75d6xYIDfO1/iLYPdZDDcEAyo1GUAReofRYWQMxrDy/z7Ga1umpb969oyOgh5eNHj867jVTCYCLsnwG7YCUtJNMBi/4IfXP7+oJLqxkPmJxIgYXqN8IoMMWhPl+a2Yso3FoE4cPjOAsP7tQmOiBwOIZ7dw3FJ4se4yqu1C3wXQEmpHfmKAGXU86ACZI
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(1800799024)(23010399003)(56012099006)(11063799006)(3023799007)(18002099003)(261026135527099003)(261022105027099003)(261028144727099003)(261026130827099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021133027099003)(261021130227099003)(261022075727099003)(261022115727099003)(261021123027099003)(261022113327099003)(261021135927099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: TPGWZkjwxTgnKCpD189QOfoBY8mQnIpZnZccqMH0KQ3+OpMunuMrQxmOoI/8Mdcg6Op+P/nYxnPmzZyjGig/OAPTo1CZ8lpvZ+f6rcNnS97MQyZGZuq8vkTMsPTlU5J7asOLMzWnjTpV2hZyr+quRm2tPgur/AgG0d/94PacPPHiSxkR7iXqfMCxqh7hBTVRNEvEulXZokZkCbCmGyDWiTy1QTFKM4/9jlud3YOW77buOcvjroRUxETBzjG7FEok+ibJhUK/Tk/YK7+NWXvsYW2Qm8Ob0c/2rS4sMgjKxn6r4qYEYnwpS6vM6SVQMzSH/rO7P6lyobW5e9vBmJUATA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6557
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008497.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c27c6b5b-1778-4fef-3550-08df61b9b882
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|376014|35042699022|1800799024|261223233116899003|14060799003|56012099006|11063799006|3023799007|18002099003|261028144727099003|261026130827099003|261026121527099003|261026140227099003|261021133027099003|261021135927099003|261021130227099003|261022115727099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info: Moo95M+MoNxDE7y8JcXcHPkatLdl7AelitlRVsMI7a7inIHDxENDlUN9IoWA0+67LzD4mQgRoRnB8R12J5SnRT3F8nnkE02me4dr7l07m8ZvSfs7XZAqPW15r6XhJFXrYRuSlm4Bo8G8XG8o6mwUfamy2whyW+dPOt7ZOJNHl7T02zZY+LAP8xbt17j/u8g+JDwvaACW6SIyMh62cXJiaExtCeoM3TsR/iVgjHWC2moNZX/ieH8skMcdq/dM3NTfbU0rTig6OsTqMvrGSPa6RdE+OEA2eJCJJENh6R2mw2k3ruFpcJxGflh/ZaPEdVWefpYS5xBHfKnBUvm1TxR/VzKTlBk/SDWxzq127amxALs3plle6CHZvrfcayQmClXOx6Zgw+QeeQ5EsABpm8XR1EVasUAyme+lT34YmbxhL7qFTnQVSSk85k4usXsmWtOTJI6v+VNM0qphbmUSJdXMYW3r6q9zblyqU21/DGN1SThguf/0OnpwclfW1d9cumFiLFrVdsSs5sHmthhmdpNA41vqygV88jdReg47Y1JFLJiTTDlbvFDzxhUtFkF1ml+RQglpzK7uu6j6F+5SsE/cYw2o8Bdhg/8hgUePL9CwXmTvhkaaqNUluuEtNP/4ozUJJhsqXn8+5Bc8JSumcVt7uO4PUCk+MmGENKPhE9pgS/A=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(35042699022)(1800799024)(261223233116899003)(14060799003)(56012099006)(11063799006)(3023799007)(18002099003)(261028144727099003)(261026130827099003)(261026121527099003)(261026140227099003)(261021133027099003)(261021135927099003)(261021130227099003)(261022115727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026135527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Dnek7xW1RzArWFekcPLVfoOJh26a8Jtb7uhVEFn6g+PpWNBf8gzMs6if4bCZZV07aAXJnLq7XXqUkrJaM+Dyg49eZtu4ikr9VpjHNyeRbvy0lCbYoWgYE2xI95FvSZxe5lMJBzDhmqKfyiK4Uz9qkMWOCrnOTEDVPUSb3V8CmVRsLniHtmkck+pVuF/vnN2/m1/vcC1jDatS96Ae9+7NY+efmAaN2eUg1S6wqamMcYHZ5b99TdBoZagYMZWAnyEcrE0rtuQs3WIkEYYZYTYJQ/fb2R2wMkrwaJslVCr619WhxYbTpprndQiGcGDgRxRjqs8Kw/khlp6qF9M5zkj+TqpOc/TynoEChUCeua6zsifL9V0mgy7Ir/xvvuh9/H7U+4XrwzKaY1AA0MmjOzg82djSS1yE8ny2qxN3qvpk+Vsj7tiwzjDZuk3vbHS74jp0
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:31:14.0818 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f653d16f-2d6a-4225-a9cc-08df61b9ccc4
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008497.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9024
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:

  Merge patch series "Avoid 64-bit divisions that need __udivdi3() or __umoddi3()" (2026-12-15 13:20:55 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-next-20261224

for you to fetch changes up to 9942f5e471bb7f66ab85ebc0e6c39534f6902d47:

  cmd: add zstdwrite (2026-12-24 11:57:11 +0100)

----------------------------------------------------------------
Pull request net-next-20261224.

net:
- phy: davicom: add DM9161B/C PHY ID
- phy: davicom: dm9161: select RMII mode from phy interface

net-lwip:
- cmd: wget: honor httpdstp for legacy arguments with lwIP
- net: lwip: serve Fastboot over UDP and TCP (11 patches)
- net: pcap: make capture available with lwIP
- net: lwip: wget: fix 0-byte summary and rate math
- net: lwip: dns: guard dns_cb() against NULL ipaddr
- net: lwip: wget: preserve non-HTTP URL schemes
- cmd: lwip: wget: decompress gzip and zstd while downloading (6
  patches)

----------------------------------------------------------------
Du Huanpeng (2):
      phy: davicom: add DM9161B/C PHY ID
      phy: davicom: dm9161: select RMII mode from phy interface

Igor Velkov (6):
      net: lwip: wget: keep the download size in 64 bits
      lib: stream_sink: write to memory
      lib: stream_sink: decompress gzip
      lib: stream_sink: decompress zstd
      cmd: lwip: wget: decompress while downloading
      cmd: add zstdwrite

James Hilliard (13):
      net: fastboot: separate the UDP protocol from the network stack
      net: fastboot: pass complete UDP packets to transport
      net: fastboot: preserve UDP reply cache across Query
      fastboot: refuse boot and flash without a complete image
      net: fastboot: negotiate the UDP packet size on Init
      net: fastboot: reply once per sequenced UDP request
      test: dm: exercise Fastboot UDP sequencing and retries
      net: lwip: let UDP senders avoid neighbor queues
      net: lwip: add UDP Fastboot server
      net: lwip: add TCP Fastboot server
      test: dm: exercise Fastboot TCP framing and lwIP listener startup
      net: pcap: make capture available with lwIP
      cmd: wget: honor httpdstp for legacy arguments with lwIP

William A. Kennington III (3):
      net: lwip: wget: fix 0-byte summary and rate math
      net: lwip: dns: guard dns_cb() against NULL ipaddr
      net: lwip: wget: preserve non-HTTP URL schemes

 MAINTAINERS                           |   6 +
 cmd/Kconfig                           |  17 +-
 cmd/Makefile                          |   1 +
 cmd/fastboot.c                        |  16 +-
 cmd/lwip/wget.c                       | 176 +++++++++-----
 cmd/zstdwrite.c                       | 115 +++++++++
 configs/sandbox_defconfig             |   3 +-
 doc/usage/cmd/wget.rst                |  48 +++-
 doc/usage/cmd/zstdwrite.rst           |  77 ++++++
 drivers/fastboot/Kconfig              |   7 +-
 drivers/fastboot/fb_command.c         |  61 +++--
 drivers/net/phy/davicom.c             |  44 +++-
 include/fastboot.h                    |  21 ++
 include/net-common.h                  |   2 +-
 include/net/fastboot_tcp.h            |  12 +-
 include/net/fastboot_udp.h            |  49 +++-
 include/stream_sink.h                 |  63 ++++-
 lib/Kconfig                           |  25 +-
 lib/lwip/lwip/src/core/ipv4/etharp.c  |   4 +
 lib/lwip/lwip/src/core/ipv6/nd6.c     |   4 +
 lib/lwip/lwip/src/core/udp.c          |   3 +
 lib/lwip/lwip/src/include/lwip/pbuf.h |   2 +
 lib/stream_sink.c                     | 443 +++++++++++++++++++++++++++++++++-
 net/Makefile                          |   3 +-
 net/fastboot-udp-common.c             | 330 +++++++++++++++++++++++++
 net/fastboot_tcp.c                    |   2 -
 net/fastboot_udp.c                    | 303 +++--------------------
 net/lwip/Makefile                     |   2 +
 net/lwip/dns.c                        |   5 +-
 net/lwip/fastboot-lwip.h              |  21 ++
 net/lwip/fastboot_tcp.c               | 371 ++++++++++++++++++++++++++++
 net/lwip/fastboot_udp.c               | 120 +++++++++
 net/lwip/wget.c                       |   8 +-
 net/net.c                             |   3 +
 test/cmd/Makefile                     |   1 +
 test/cmd/zstdwrite.c                  | 104 ++++++++
 test/dm/Makefile                      |   4 +
 test/dm/fastboot.c                    |  68 ++++++
 test/dm/fastboot_tcp.c                | 180 ++++++++++++++
 test/dm/fastboot_udp.c                | 388 +++++++++++++++++++++++++++++
 test/dm/lwip_ipv6.c                   | 206 +++++++++++++++-
 test/lib/stream_sink.c                | 341 +++++++++++++++++++++++++-
 42 files changed, 3242 insertions(+), 417 deletions(-)
 create mode 100644 cmd/zstdwrite.c
 create mode 100644 doc/usage/cmd/zstdwrite.rst
 create mode 100644 net/fastboot-udp-common.c
 create mode 100644 net/lwip/fastboot-lwip.h
 create mode 100644 net/lwip/fastboot_tcp.c
 create mode 100644 net/lwip/fastboot_udp.c
 create mode 100644 test/cmd/zstdwrite.c
 create mode 100644 test/dm/fastboot_tcp.c
 create mode 100644 test/dm/fastboot_udp.c

CI link: https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/pipelines/2594

Thanks,
-- 
Jerome

