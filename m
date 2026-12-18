Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5339606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aADH4bEb;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=a/4qZsih;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=a/4qZsih
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C9988233F;
	Fri, 18 Dec 2026 14:24:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id whwNct4iewjk; Fri, 18 Dec 2026 14:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A356782324
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603862;
	b=InXU1wcX5hSZoe6fD6TpBewneY6ymmIxsMdf9tuKp+WYeTl12XobtMee105xgX3KMEaj
	 S09quk5te9JF/48AI1kjaIGFQvNbExffNUezUnAMPJHLEAmXRQiTBo2e5A/cMnMvWR2C9
	 Aot0GTUe3mZc44jK7ck8Ran1YOxdfUkr+xBccDARAxeefEF6bH+4GIiCA2/VzzxJqz/5X
	 maa746kRZNlHE35lICQm4exwapuSev4ZWwJDx7OQF6SYhQ3upbZ4gVMYbfaE2ok7z9apU
	 AWzkCEM5ZfC/okgGwI7xoxFbjJ029OOzsHQpR8jTaVhH9ngAJHnWGcWnpixGaAOr8wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603862;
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
	bh=OTEO+K+Fk9F3yYGEgOJM6SA70+obgZT+7STqt4zWgGw=;
	b=oTR1cb8ONM31yWctw2aw6PSaeINlm55tgNwl/UR7k1jrt8ulSTV3zUeqZebX/hUWBhh9
	 OV4Wh36hi0MEf05H/d9l9KBvKzY94YbLVL5kYYAKeNtLWy3stTvuonSBlv0rD+nb6apMI
	 O50KCw6lWyILTb4PJqMbCxbw/y4yE/xfoprb6BTgHCkO1SideSxizbof1+6C+HE2nn/ch
	 opZFmANzEl+uWRMY0je1/egoD6lv8wcQn3Wh/850MAtSXVWzy6elMIQzDAoy8x1+IMzFg
	 nopanWMt8rpPgV9ax+216slDJp+8Auw45Sd6IzJmdRJJ4ZcG2cmMzCKd62frnSlRXcg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603862;
	bh=OTEO+K+Fk9F3yYGEgOJM6SA70+obgZT+7STqt4zWgGw=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aADH4bEbuztk4QBbhR9hXaDNSoF1q0CRtOUoqPz2RirrzG8MWLq6aBgmjJapa+vQQ
	 Jg6Eu0uMlD5NfvPmiM8PogAPFRGC6320XHFqspELg2Gq9QlVq5S8uDQhGOohR0jQdN
	 MOXYENlLbOaq3ecBVEkvvCArejf7Zhkykhb8nSmWaKnxDbAE+liZ03Q5I3cKQt9zAe
	 85LQ8lAVYgwwdUEk1/yUiJgRwD3Wsq9tdQmH9Dc+QsJ8u5PbEFnBwWQbsbNNjdZp8R
	 vumlRMSLZr30jLPL12VQchkQPlqO4H+Vq1B911T56y1BxYBwvP5CcOUhgFzmzWWyBY
	 63ehXdhHeNwhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A356782324;
	Fri, 18 Dec 2026 14:24:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AC683F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:24:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9234940C9A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Ywnus3ltbeb for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C262E40C92
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=a/4qZsih; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=a/4qZsih
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C262E40C92
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTEO+K+Fk9F3yYGEgOJM6SA70+obgZT+7STqt4zWgGw=;
 b=a/4qZsihNnEjPmJ2qXFITzLC2mgVMGRwItb3xVpvFyyLL6n8UNe1UhGukZFYaH5AbHQRK79RtzkPrS8eD8MorUEPxnh0W8cnG4gxaKtAPj0piGAXERM7TYlOJCR4F87xNGclY0j3iCbD9AbvuN2aS7LHiWCeWcibW/m/XJv9nuY=
Received: from DU7PR01CA0013.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::8) by PAWPR08MB11522.eurprd08.prod.outlook.com
 (2603:10a6:102:50e::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 14:24:09 +0000
Received: from MAD0EPF000008BC.eurprd04.prod.outlook.com
 (2603:10a6:10:50f:cafe::ac) by DU7PR01CA0013.outlook.office365.com
 (2603:10a6:10:50f::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 14:24:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008BC.mail.protection.outlook.com (10.167.241.171) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 14:24:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTEO+K+Fk9F3yYGEgOJM6SA70+obgZT+7STqt4zWgGw=;
 b=a/4qZsihNnEjPmJ2qXFITzLC2mgVMGRwItb3xVpvFyyLL6n8UNe1UhGukZFYaH5AbHQRK79RtzkPrS8eD8MorUEPxnh0W8cnG4gxaKtAPj0piGAXERM7TYlOJCR4F87xNGclY0j3iCbD9AbvuN2aS7LHiWCeWcibW/m/XJv9nuY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DB5PR08MB10162.eurprd08.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 14:23:36 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 14:23:35 +0000
Message-ID: <03e94af0-3516-4028-b45c-26e998fcbf32@arm.com>
Date: Fri, 18 Dec 2026 15:23:34 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: [GIT PULL] Please pull net-20261218 into main
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR3PR09CA0005.eurprd09.prod.outlook.com
 (2603:10a6:102:b7::10) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DB5PR08MB10162:EE_|MAD0EPF000008BC:EE_|PAWPR08MB11522:EE_
client-request-id: b1fa98d5-acca-4d6e-88c5-3fbe93851c05
request-id: 8042d2af-1682-4312-d160-08df5d12808e
X-MS-Office365-Filtering-Correlation-Id: 6f97b705-e802-4c6b-88fd-08df5d12943b
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|18002099003|10067099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info-Original: S/K43vYeDppVbrLRM+aFOEP7vz0hyFo/3ebgR0hSt9Rq1G8bhNZ8bviU4HnwQHf9pHt4vzEu7cvPDDvLJBSN0s/dws/lQ/jIh0h7VxDwnoiz7Ww3YqgNjT9EKoAQRlrgpZYKf+VIS8GZIeadFIVJhStpw+5vnloJAmgcbw63e5haCkv0hrwCuIq+56iTIxWoC/w5KJ8nYJI9d+Azkn3mpY7IP/GBhBQVB8NBGqQ63q2HO5VjSMu6QTTKpUp9wGxC1MMmLAjGAOKw6rW6HKO1X69atrA/JyaziQQYHGFz8yPkdchf7Zhym+s4/1DOSOs45o6x68im26NH4M8UWEQDQiqaGBl0cnJPRFgdUx1hHgDpyPXBrxjMHkYzplgwv065xYLHfHLGCFdyeeHm9ml9aen20pNU0onDb6yNj9ypPYqMpcH22RvylGQRiUBq3H0nLLJfkO9tSXpEC1iIjG1Lxn1pSxfhpS0JTSQheoqpVw89tbPZ2o9wMi7B+Kq8qPMOZ4tTQyQDPsg5CsqLVoFRsMEKx8Brmc0oMm8nmxovTw/y/Ss3nHcfc5LJRt3S/gB4RuZJ2FZ/sK9GUfhNPFTXMsovig7Yj8K8Gj3eRW5ap+fHY8Eo+pZKxOyLmIAeAQBj
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Dd0PSOjsXce5sP+6qBLTZ6Z4Wwti+KOqbBybeclZ6YwcXl1xIpWAX3qnBNuaCMxgpRtYQGQK9wzLFWRFOxJ4zCBrlGwV/HnXkpKSNPYTTtXma68gp4GIAdu1PxvozC2dubjtJCspXFug88Tt0eiKRXGHsJNa6sn2eFMhfn8aEI42T0KGdo78PTjj7Msa6YOu5WVKpUCYhjblUPHo5mVgCdtNLKJ5I10dWOmxqTUWrS0e+/ytyvAJmeRmwwgAv8YUQq07V5UHiXuxTmQZVY/bmWs2+p26bYrXcnxQIfS2s4dbl3Y8mgJklka7GD4ao61q65HxJQeqVybnah+Knpj23w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR08MB10162
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008BC.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 8042d2af-1682-4312-d160-08df5d12808e
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|35042699022|14060799003|23010399003|376014|82310400026|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|11063799006|261026140227099003|13003099007;
X-Microsoft-Antispam-Message-Info: ATRduVgKMMZGdwr43Oe7Kblitwdj2kxyRVokfg2FsZ7jGhTzUa8iRBrYaTExh2khcGU2oUARFQbsWPgwxRtLwQN/UkJaWybhJAsPRT/FkFQsmQXeamjOMqw4pSbSvlMdetDTbR2BCtbOnRHX2gfuigR6DitglvVyj+e+UpRXsnlXSZgIxOkExlKExcEo2opWE57rKJuwP6CNJVV6xGIlJjU9t0mTgP7zep6mDGgzwGwI7Wi7G9WpDu4lrxH7r0WjeU2VKrC3dIJGSmGpEsG3hVuoIdBknuUScaj7lN2x8skwcNRc8P+ZsoZzXDpKwUaKgvp1Z67pNQN6Az3P2gx+Wi57+wFiLoabEFndgQ1Ow2t9JXA9hpNIhhRIGDAQi2u8HESSY/Y5OnuY12SpoJnjNk1Mqi8+Ox7CbTdAdHEqI0DLc8qnoH/d6/7Dql6yT+6k0f456siPvh//OhOXC7I7iyUXFYXY1tUoWe6EaxJAW/r8xLHA2XzZxM6BJZKYyNeY3/nuvax6xlIVuGPFFCDEmJfkqD4j5Pj580QKqkpq9ZmqVkj5DUtPBXlVwck3b824Ly6llZW8PQbc1NOWYxkQUd1fH+NnR2hi28hLrLogLhwKuxpND61t2RMeaiPR6NIkDLJchvNvpIU5SdnJR3GjAk82T2mvUOpzcBN0ppGC3GY=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(35042699022)(14060799003)(23010399003)(376014)(82310400026)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(11063799006)(261026140227099003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6JmqFimYsn2KYCxLk8J+7SD7e34sK0LnYBlKTC/ebMgJkWGNLNFCCz6AtQfwuSxgLjy2WKDHI6MPxNwoUQLNW3/idoL+pop+t6UkGl27iDbShLWJR3tlgVc/RnpnOqzAUVcfpMp7km2Sy3QeH0kC99c+uylC5/Ok9O8mTIYkbD8YhOkVNWZ2cN7h/2IjHBRoQ4BAIX5k0ns0afOTv5XGm9kkLurebVg2/mkTpaHDXQvV/QPKsZcdLb9JzTS7MHapXY6ceJ3goThIdGQinAy4LM4W8euU8LZAeR2rt/UNVJQ9tzUL2AlsjVmt+PE2rR1x5WcXrT2FaVo7kwfObG6fB33/PzlGJoVeDmRT+vMFD7XkaDdfAyP3HrQ7ljosKP+LYbTtyLZFmX9kzjyIjeItHjccLLxD6b5/SilgXSS9nWMd/LphiOsq9gKQlwNHzIBL
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:24:08.6622 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f97b705-e802-4c6b-88fd-08df5d12943b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB11522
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit ddb50d58ee013903c11cb9a8f066cfe0b845b842:

  Prepare v2027.01-rc4 (2026-12-07 17:51:58 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-20261218

for you to fetch changes up to df95e89788cda4bb9c85acb575b18ce8d1e08bee:

  net: phy: motorcomm: Only program the RGMII delays in RGMII mode (2026-12-18 10:53:38 +0100)

----------------------------------------------------------------
Pull request net-20261218.

net:
- net: ftmac100: fix TX and RX descriptor handling (4 patches)
- net: dwc_eth_qos: don't free a borrowed MDIO bus
- net: dwc_eth_qos and Motorcomm PHY fixes (3 patches)

net-legacy:
- net: tftp: fixes for tftpsrv and windowed transfers (2/3 patches)

----------------------------------------------------------------
Joshua Yeong (3):
      net: dwc_eth_qos: Fix the FDT_64BIT guard in the invalid address message
      net: phy: motorcomm: Fail the status parse on an unknown YT8531 speed
      net: phy: motorcomm: Only program the RGMII delays in RGMII mode

Randolph Lin (1):
      net: ftmac100: finish with an RX buffer before giving it back

Victor Cheng-Yen Yang (5):
      net: ftmac100: return 0 from send() on success
      net: ftmac100: stop sending each TX frame twice
      net: ftmac100: give back RX descriptors that have errors
      net: tftp: start the transfer timer of tftpsrv
      net: tftp: fix the gap check for block numbers above 32767

Ze Huang (1):
      net: dwc_eth_qos: don't free a borrowed MDIO bus

 drivers/net/dwc_eth_qos.c   |  9 ++++++---
 drivers/net/dwc_eth_qos.h   |  1 +
 drivers/net/ftmac100.c      | 43 +++++++++++++++++++++++++++++++++++--------
 drivers/net/phy/motorcomm.c | 22 ++++++++++++++++------
 net/tftp.c                  | 10 ++++++----
 5 files changed, 64 insertions(+), 21 deletions(-)

CI link: https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/pipelines/2530

Thanks,
-- 
Jerome

