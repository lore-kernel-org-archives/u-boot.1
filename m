Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE6C606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 11:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Lv0AGNnP;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=MF7sVrZa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CBA280F78;
	Wed,  2 Dec 2026 11:07:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7YNph38bLgSy; Wed,  2 Dec 2026 11:07:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D9CC280F42
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796209634;
	b=qTsmKcTsfB7EXYcrkj3UpXXH/EZ9BDizxlcDShdc+wjrLRDOrK2EiHjKykLEga7R1xwq
	 zPOpnBYl4FYZU0LW/aPrnoNc68PxzhcojfgszD1QqYAveRLw6/jeIVGajouIsqRtlUKFE
	 uW0f8SEZn3025nCdTcV8OpUKzaz4Db1USmj476PC5N/6UPc0EcoCkTbYsQMMM1Pndvdo/
	 mIIht1GjVOXFKsDgHb3cEfux7HiXIwR1eMr7KuKRuR9a7SHClRhPWGxfQ6LaClesqcRoa
	 wuiBmb7vAK6MCTRONPGHssgGrk+VWSftwKBeSWQs7q2z29RekjLdSbuMkRx4BgiG4dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796209634;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=kifb9cHl4OY+1HEdEFFAZ8EKzaxsP+rgzsTIjdt3jOY=;
	b=FctBfsA0JFirH7PfLp5WIkrowatz/fJC+vxfyLw3tmkTXEsg7p8nGERIOZe+Qs7jZ9K+
	 B3+jUSQ2ZwcUEy0ueYQtnsX2JfXsFrOwrC4NHShTDoE5CH9eQfmSjMn+71xYLCXr51Qgs
	 2MO1W/4ma7MAA+s23VAR38Pohad/8bf78JTtpoHeEB0byCLnOStdogZekRE+UHW4XmBTv
	 Rb2aoyiWjqPlU3tSPepcXkKKnfu5CbQChUc6AI8QU5RjDVzZizzqFr67USxdmXbZGpO1I
	 IHiBy3gtHPIuEOWyYEbmoWtXB0fU6RDXjFgSwcZw2r2GXrzJ/uiCWu/1p8dD98zYbtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796209634;
	bh=kifb9cHl4OY+1HEdEFFAZ8EKzaxsP+rgzsTIjdt3jOY=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lv0AGNnPehHWsfvth+qLPPX2pHmJXP/rXGm8Hnv1bcTJWqqdrIUKZOr0rz/yrnBd9
	 ExFkUKymhMBmLQSwP46/4Rb94rWEn0k2zwvtaPCKJsLVydEUMiOGvOoW5uz46HdCGB
	 ECKFspyUm6C5xdRKrGD62KgJKtsqj4TqMsjROwTdWMqna5y+E/bsjtKCGADj4MZVRS
	 Y9gbPGTnujRWYMPBXeSZDU3+KOOdQWKrl19t1ou+VLxgke+XW17OpnsP+hTCa9Uztz
	 SZvHfWX+Ynx9iESesUxW8Yem9EOlTRQ2I0lGXBwQTcI84n9mhYEFEr25z/iarmvwmj
	 0JKyQZ6Y9tJLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9CC280F42;
	Wed,  2 Dec 2026 11:07:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DCEF9427
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:07:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ACC8C60719
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:07:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IuLc2EPF0kzy for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 11:07:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1884A606C2
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=MF7sVrZa
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1884A606C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:07:05 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 61199847EC; Wed,  2 Dec 2026 12:07:03 +0100 (CET)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id F273B847DF
 for <u-boot@lists.denx.de>; Wed,  2 Dec 2026 12:06:55 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=quentin.schulz@cherry.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kifb9cHl4OY+1HEdEFFAZ8EKzaxsP+rgzsTIjdt3jOY=;
 b=MF7sVrZaQbktL+AbQhHSkSDaHYPV2zwDfZfnL/bMgcwQqEBSRPWl+dkpRRIUYJRw7y4tM77oDVuwv3bXtLKeFMyXG9qjM3bnwnaDWbXiutNqH2pv2ykIc9mlbE1k2sX3dNZp2zOfP1DlBF7mpyf0cgWj+LAEf3kRycs5XETG2Hc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DUZPR04MB9748.eurprd04.prod.outlook.com (2603:10a6:10:4e0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:06:53 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:06:53 +0000
Message-ID: <9e8236fc-5e5a-45f3-83ce-908a0b46e0af@cherry.de>
Date: Wed, 2 Dec 2026 12:06:51 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Possible infinite loop and out-of-bounds read:
 dhcp6_parse_ia_options omits 4-byte option header advance and IAADDR length
 check
To: Blake Jiang <blake970612@gmail.com>, u-boot@lists.denx.de
References: <CALA4Ncvc83hceqpdOknKXT5y1aTt2Uq5fjCbnCaQ7tVDOj-7+A@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <CALA4Ncvc83hceqpdOknKXT5y1aTt2Uq5fjCbnCaQ7tVDOj-7+A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0010.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34f::11) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DUZPR04MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e9a8fe5-41eb-4a60-8e34-08df50645f03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|10070799003|1800799024|376014|366016|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261022113327099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: yRyRnGjgk3Xs0Any4rCn6CJuoWNHT1fD79HmwE/0TCwhPokB2SNSGadkNodrwM3yFr67ar7mkTfTLswTe0rPMO5Ibdw13GWPEMHg5ijVotGtE1YB19DORquMOVDWWDe95gkNPTJB1ez/KSOl154j0cSZIXhpGcR/19IMRonEmSXpQZYsM33ioentVQEynD4NIT+Eqv83xA20NaatUzrK5J8amwGIIOTz3TXW/oJklSnnppt9G7UTxCCGKLJXUBpeAvyqMJcVlcVJSbWIPH9vbjYG7OrhTIwzOjwn3YAU5jzOMBHjDR1FMvJ5ZGPSSByvqwBO0Ra0DoV3yhhKzNE7/1WzLnJzwavcL+FaTAuVNnGHZ09lcKPUSqFqQB3t98cjMrnfr0rk3oaTVeNM5ecHi/2YLvEOohGs6A+a3fPqYyEWrOyQ+kDc90gBxii8OCI39DfUcjU0cIMStQlh3LInaKY9uXLL4tmDfEUMYF9HgShjhtDcbv3Ntt/LMZc0edL7aGTte+vKfJtDuvfDwj1SbCc+lXq2EwBOqy1tp52VZGFPC1XqNZut9cMa50YXZ+bwWIwzGWUOwLLPabUMIP4z9kl/laiodi2wHNinwRxIg350artHEpqC5r1ojj25T3YU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11153.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(10070799003)(1800799024)(376014)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022113327099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VGF6WWY3NC9mdXJPVE9uejR2dGNQSkFCenVYU0NmUlRzQnh3TUMxOVEzYUUz?=
 =?utf-8?B?SFlWbFEzNHhhRU12SHpCa0hoanNyL1F1bU5PbFZIK2trRERLQzRRTEl4eGhn?=
 =?utf-8?B?cDl6cXpQNVNET3lmcWZhQ1h2ZmZZdlhNSFIxeWtqZVJheStpVWdndnNiOXYx?=
 =?utf-8?B?QlZoUEhyNHRMdlI3N1QzTzZlcGZ5bWU5emhpSWs1OFNVWkFCL21Va29ySjd1?=
 =?utf-8?B?bnVKUEZIditvUngwQngxa3gzWkwrZkJlVlk3V2xQME5FaGxRSXdyYVphYVh2?=
 =?utf-8?B?WVY2Y3FMdXJQZXlYVWtXci9TVkpQOXR0b3ZsK0F0STZKb2oxK0Q3dDM2V1V2?=
 =?utf-8?B?RDRJM3ZQUkZSU0k0UG5LNFVmdUlWbEZGT3V3U0dvcysydThlaVdRVzZEaVFX?=
 =?utf-8?B?UGxwL1M5c2V1U2hkWW9CRFFqUWw3QTZkcjJncTM1YTVUd05rdlpSWGpWaklv?=
 =?utf-8?B?Y04yekNmRkRUSVU4WUJRUkxwTTN2QjYxMEszdFp3ZlRPdDhrSEhxK2U1Z2VH?=
 =?utf-8?B?T0tVOU5HK3lZRkt3MUVTb2dIa1l3N0t5bzh6My9vWTk4TVJERjl6bTZTU05x?=
 =?utf-8?B?eE9BTithVkpEdzhHdzk4dE9kZjk1SUpEeXdtcTVnQ1VZa3ZUVXpKeTN5UGZZ?=
 =?utf-8?B?V0FvMURiWGp5VDZxNGR5UzVPQUkwZ0t0azRRRUlleHA4UFJNWE1lY2oxbnZW?=
 =?utf-8?B?elpVU0ZjY1dnc0FMVjgrL3pDWmF3Ly9JSVlpeWl6anFValdBNFcyUFd0MjlR?=
 =?utf-8?B?bHZ4R0ZGQjRMNFMvOXExbzUyYTdGZTc3blBmaUt5VG1URXE5dmx1WnF5d0ZF?=
 =?utf-8?B?S3FZWUg2UUxBVHc3QTR6alkzOFJtcDBRSnNMUDJwVWlrRUx0Y3Brb0JOOFo4?=
 =?utf-8?B?NGd4M3VJSWVMaThna3RPM3JxV0x5c3k0S2Qra0VYL3hNRnpPemhzV0E4MjVL?=
 =?utf-8?B?TVZabGpTRnJOWXA1LzVpMDdHUDc0NjRMOGZkTUhkZkppZDNEdnRaRjdYcHlX?=
 =?utf-8?B?bEZlZzJWemh5SXZoa3B4ZUFwV09OeXlCUVJxSXFVMmJNUlljTWRXalVqRzlO?=
 =?utf-8?B?OWRqdThsVGUxODlOaGhlM3pTQ1hickdZM04rcTZKRGZMZFRzWkZubDF6K0hk?=
 =?utf-8?B?UncxNUd3Vk85YU1WQmV5ekZzSEVYMzc4dUwvMGRjKzJBSjltUi9OaXhlUE5L?=
 =?utf-8?B?VlFQN3NyRWdpaTlRSEpGTkRaMDVTZm9zZDdKbUZoM20ycHlFVmVJK1lmMGZB?=
 =?utf-8?B?TFV1MWFmaVp1TWVrS2FJTEJYdFRIYS9XTENPVXZMczd2SG1CWW5FR0QrQzBa?=
 =?utf-8?B?d3VWRDBOdS9aY1UwY3VacDNuRzV5K0RMelNNS2kxbytHZHFhams1UFpJYmVF?=
 =?utf-8?B?UzhiVWMvREEyWHBGVXRIY2xVYVk4T0p3dWJFMDhCV2dHZUdxZ2NYV1JTWFJD?=
 =?utf-8?B?UVozRHhCamI1NklCaGJZRTh4dE9Vd1ZtcGtWeVdQTFk0U3JyT1BVeFdmbWF2?=
 =?utf-8?B?cUhyQTB3ZldkSm9vdEtWNTF5bk5QaFdvZWFMTDdiNFNGb2lOWnlPV0RlRzhj?=
 =?utf-8?B?Z3d3c0xRS2xOdVA3NnQ4bFZTS3k0YTNKeU0xQ0duZzgzS3o5c0owRERZTmNs?=
 =?utf-8?B?MzlNTEdrKzdUWWk5NUZlVWpBZ091L3REOVUwY0lHa3VVeU5xcHNITW9Xdm04?=
 =?utf-8?B?TGhWc29pSnFnTmN6bDdXS2tWRmF6cmJrYURHU3MrWnpQQ1ZrOTkzWkllNzlj?=
 =?utf-8?B?SEtlbjZBWjd3U1QzZDNYQTV1SnVVQjhnMjJwaDFVakZTSk1wcFpGdlpHamNV?=
 =?utf-8?B?NVF5ZGtJMXVMNGpBMGJnY05WTDk0RU5xMmo1TE1EYkkrcGkwc3JyMFBVMStY?=
 =?utf-8?B?UUcrd3ZrTDhoNHFkMnpKd2w2N3ljTU5HR3BGcy8rL1M4ekh0VzN0OXcyZCtP?=
 =?utf-8?B?TGFrWkxWMHFBLzlkdGNBQWpOdGVORm4wQklBT051VldNREVNTlQ4ZVIwa1Jm?=
 =?utf-8?B?YXgvV05WTkM3SVZFVzI0ZTZja25kWkxvcUtjVzk5dlBLTDRGMmJsNGo2eFc4?=
 =?utf-8?B?amd1cGM0OFc5SkxDSE5TYXpJRm1icDg4UGZLQmY3dk1oRWRRazkyYncwSll4?=
 =?utf-8?B?dmI5bUhIcGh3THMrejNsck03WFNWU0pGcU5sSk1mNDNXa2hZWndsaW1ZME9s?=
 =?utf-8?B?cWVuTzVVU0VJMEkzM0tlbUN4QWlobTlRT1l2a09Gc0lWVkZGS0FCbEE2cDZp?=
 =?utf-8?B?SWxMUmhFbzV2N3A0WkRnTzJDK21mS3d5cmVFQTB2ZFlhMStxNWN6cXVaRUNn?=
 =?utf-8?B?MlZlU3ZPTmJ5eEpPK3BZU0hWMHVjQlZGYkRVaHhtUTRmVUxjanJObW12cm9w?=
 =?utf-8?Q?Tv5Sl0Df3YtWdwHi/fBt6P7JXRFLcjqmFy/byoWJx8Mqt?=
X-MS-Exchange-AntiSpam-MessageData-1: 8epLqSsElRFKf15IqdZt4rTDMp2p4PjiGz4=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e9a8fe5-41eb-4a60-8e34-08df50645f03
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:06:53.2846 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FX+GZMpGI07rJQFK5DjCbtgu02YidLkaHPeuMtYw31xCaG4uhaePx8u5v7nxduIrOjOF5/tmnZW0JtP+PdAliFIp5Zh7dgsrTptmSPeysdY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9748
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 12:43 PM, Blake Jiang wrote:
> You don't often get email from blake970612@gmail.com. Learn why this is important<https://aka.ms/LearnAboutSenderIdentification>
> Possible infinite loop and out-of-bounds read: dhcp6_parse_ia_options omits 4-byte option header advance and IAADDR length check
> Description
> 
> In net/dhcpv6.c (commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d, also in v2027.01-rc3), dhcp6_parse_ia_options initializes ia_option_hdr once outside the while loop (:270), never updates ia_option_hdr inside the loop (:276 repeatedly switches on the first sub-option’s option_id), advances ia_option_ptr by ntohs(...->option_len) without adding sizeof(struct dhcp6_option_hdr) (4 bytes, :293), uses sizeof(struct dhcp6_hdr) instead of sizeof(struct dhcp6_option_hdr) (:280, 285), and reads 16 bytes for DHCP6_OPTION_IAADDR without checking sub-option length:
> 
> // dhcp6_parse_ia_options, net/dhcpv6.c:266-295
> static void dhcp6_parse_ia_options(struct dhcp6_option_hdr *ia_ptr, uchar *ia_option_ptr)
> {
>          struct dhcp6_option_hdr *ia_option_hdr;
> 
>          ia_option_hdr = (struct dhcp6_option_hdr *)ia_option_ptr;
> 
>          while (ia_option_ptr < ((uchar *)ia_ptr + ntohs(ia_ptr->option_len))) {
>                  switch (ntohs(ia_option_hdr->option_id)) {
>                  case DHCP6_OPTION_IAADDR:
>                          sm_params.rx_status.ia_addr_found = true;
>                          net_copy_ip6(&sm_params.rx_status.ia_addr_ipv6,
>                                       (ia_option_ptr + sizeof(struct dhcp6_hdr)));
>                          debug("DHCP6_OPTION_IAADDR FOUND\n");
>                          break;
> ...
>                  }
> 
>                  ia_option_ptr += ntohs(((struct dhcp6_option_hdr *)ia_option_ptr)->option_len);
>          }
> }
> 
> 
> When a DHCPv6 Advertise or Reply packet contains an IA_NA or IA_TA option encapsulating any sub-option with option_len == 0, ia_option_ptr += 0 never advances and dhcp6_parse_ia_options spins forever during network boot.
> 
> By contrast, the outer option loop in dhcp6_parse_options (net/dhcpv6.c:319-326, 368) advances by sizeof(struct dhcp6_option_hdr) + option_len (note :320 also writes sizeof(struct dhcp6_hdr) where struct dhcp6_option_hdr is 4 bytes) and checks option_ptr + option_len > rx_pkt + len.
> 
> Reproduction
> 
> Environment: macOS 27.2.0 (arm64), Apple clang 21.0.0 (clang-2100.3.34.2).
> 
> Built a standalone harness lifting dhcp6_parse_ia_options (net/dhcpv6.c:266-295) and passed an IA_NA option containing a 4-byte sub-option with option_len = 0:
> 
> clang -O0 -g standalone.c -o repro && ./repro
> 
> 
> The process hung indefinitely (> 2.0s timeout) because ia_option_ptr += 0 never progressed. Updating ia_option_hdr on each iteration and advancing by sizeof(struct dhcp6_option_hdr) + sub_len with bounds checks completed immediately (0.00s).
> 
> Suggested fix
> 

If you have a fix, send it in the proper format, c.f. 
https://docs.u-boot-project.org/en/latest/develop/sending_patches.html
