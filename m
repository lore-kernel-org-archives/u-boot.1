Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C748606A32F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sh4DuEU9;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xhI1pmun
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0736940F47;
	Fri, 18 Dec 2026 10:05:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bNJpqUwoiuP6; Fri, 18 Dec 2026 10:05:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4630540E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797588335;
	b=fG6Ip3nJWnTu4WdzNdkW+UQl0dL0AI+vfMMnaV0zNSfHagxrb9s8QeAtkhBJztTKk+QX
	 SL9bl6lUKJXNU+yTD8dsCc7G0a7+QJxDd+13Q2j2p7K3jznlRmotofqaeM048yhgZIPvR
	 WshEHadcbF7sqAvFu2tAsF3Hte+IhoK+tmByMx4QDujCWQTHa/U6VGC21y6UT0wXDMMDr
	 GysWpPOSSU9MDfrKmku6zcPJmvftljaN1HPN3ZNHONzKMo/Dq4zXgfwLXLv30Ely6ttG2
	 Jr7A+KQynw1Be9saiMrJD8g1CP5mfAE/xtaoBdVU5mOA4YSg4LTcIeDY6LnswOJSjlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797588335;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J83kwZmibFqGbmzyBwLmaeBAX3bpdVhDpHLlSLclpu0=;
	b=skxUMs0yRVcvX0+LrqWr+aVXsDPc57hqQL+PuO5O+JHYrjFMmRzVvjKehgwimMigBg7q
	 aR/hHJIKhknR07JsijofVtKfM8d7PuPy5DZzhwqxggjojgabTrq8GaYWLB604RJHNw1pg
	 igPH8Ye75LwIiWdO7acb2yMbU6N/obzyu/5paJq4nNuxTIqSdiPl+BFzQbr2UUXYCDPWq
	 HB0kpKLJmyIt4eydcbGDMEHQW1AA6F2Vg2WcHyWrhJY73ne/yZ37Pg/FY8XmnQhMz2tC/
	 hwmrsdOcGV+K4dXjFZAqs4jt3Q6ZhzHtHsR2kTPZH7TkYUdPB1bs+5g2z3H9HK87gXA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797588335;
	bh=J83kwZmibFqGbmzyBwLmaeBAX3bpdVhDpHLlSLclpu0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sh4DuEU90Vv0spiAQBNh8f1+aNVQfHw0/P1cydcny3XVaaSqjIYHQ4fAYcy1ZMO1h
	 XqwrO1bIBgr4F4UsHIZNNT58TbeUvRKmP5nHF0XIHBp36FEAuUglNOeBRb+6CKYyj8
	 RG6edTguQV1TD4x1nY/ilgr3t1UXSTR7fFStdUGY8rjvsuE1UcrP3Hq/8N1bjVRoru
	 03dmubcZIx+sP+vZWqsplwf7FAfVMksf+Do4Y1AyqAyIguYoTQ5JGKwba5aAiyeWlw
	 vFeKLBUNZRpMWoD0zzIHhU7L1i72YqRNbZvxLT88kVBeHK/DfjOGhRG+u92S3Wk5RZ
	 4YPGz15MRVwOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4630540E53;
	Fri, 18 Dec 2026 10:05:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11EDDD7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:05:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 02F50822C0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:05:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2-CKx802hJh for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 10:05:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC402822B6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=xhI1pmun
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EC402822B6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J83kwZmibFqGbmzyBwLmaeBAX3bpdVhDpHLlSLclpu0=;
 b=xhI1pmunZUK0gSjgys+ZKeyzpJOvMEL/ih4BcidXYj0t6RMbc4Sjm2bIrcciRQyuvYSpiQ3N+uGHWBMVI1HibFQb8rdaKR9M8QT8o/2597Y047HE1Cy6I4E1dQqEJ4m39RfuxRNRpSAmf5bcJxZe1PxuGnfYt1O+YLXR8PExoNM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by IA0PPFD78AA37BB.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::be6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 18 Dec
 2026 10:05:25 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:05:25 +0000
Message-ID: <dcd7fe1d-6406-48f0-9352-f5c140e1c3fe@amd.com>
Date: Fri, 18 Dec 2026 11:05:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: zynqmp_gqspi: Clear DLY0 for ZynqMP above 100 MHz
To: Padmarao Begari <padmarao.begari@amd.com>, u-boot@lists.u-boot-project.org
Cc: git@amd.com, Prasad Kummari <prasad.kummari@amd.com>,
 Tom Rini <trini@konsulko.com>, Suraj Kakade <suraj.hanumantkakade@amd.com>,
 Jagan Teki <jagan@openedev.com>,
 Siva Durga Prasad Paladugu <siva.durga.prasad.paladugu@amd.com>
References: <20261210105659.1190288-1-padmarao.begari@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261210105659.1190288-1-padmarao.begari@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0300.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::35) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|IA0PPFD78AA37BB:EE_
X-MS-Office365-Filtering-Correlation-Id: 16e8e17c-52f3-4a06-8119-08df5cee6f9f
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|11063799006|56012099006|261009220027099003|261009221227099003|261009223027099003|261009223327099003|261009221727099003|22082099003|18002099003|261021123027099003|261102123227099003|261022113327099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: yeGurlY4yWym56/IPGd5tq4YLLBcepme4MNv8b6p0R2BlxmqNzGXwbrovcYro/0ZBL3u9xGM4oRCTZDMEx2CibS0MGboD4UFiLdh4RNnItOJrlo6ObtgQxdKvy/NKTN07pZoN75f1ZFmGO5MMAf9J2oQ5uT/NK1/Ilj/fwOuvobfQNAfoEKo8O3A2ZP358SW71qZGzEh8fUTXuLg4h5pNT1eFChsLHA+ybI1Tyxspam+VJxwmSCLF+a8VH8dt77waZZsZmyEJjVm1Ynd6RrwbhlTyr8lpi7OEQ7LDBdM7WqHqxKDIwoEg0D7kVm2LLKLghLF39Is0Hx2mKgoy3pV3Q8h75bgDglwXfGqEKLkECNCQWPhEpiymDXi1N+vivwVwaID+HUP2vaBVNXpuqx/vczVZqX4RF6MMtkmiOAh4Q9Ko3kGFCnPkoXM+rYETxtmY1w7FjHivq8OvjilgAhWshhYTcRPe/RWXX/wz8sTQmyyf44pl4plx4/6faqMz5B4zy/TwNUW2OqfxLT+hACqE8ByPHQ1Ny14cLL6WabDEoY1VKj875xCKFgCk+iADpNpFLVA38wR824qjS6cohpJJxtsJXJTQG2G1H6k9bDb99npuSu9iEvQbV8aoVYA57OtTtzlf+/42ahV6cdvLqK0NKGjcwHBBOIp/Qo4PCkN3uo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(11063799006)(56012099006)(261009220027099003)(261009221227099003)(261009223027099003)(261009223327099003)(261009221727099003)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261022113327099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZERJVm1OVWhkeWhYd3lMWitaWU9SWDFhZ3ZXeGNWNFlLQ2tDZU42WjZlK1Rt?=
 =?utf-8?B?b3RBRGdJeXYyV3poRUdOQmJVWllucExGZFhaOXB0OHBKLzVUSkhhUE9SamNN?=
 =?utf-8?B?OHlsb2g5RHRieFJMRnRZREpxanFxcmlOM1RaMXJRT2FmZGcvK1Z6WTR4WHZi?=
 =?utf-8?B?dkhZdVU5d2xSbFpiZXFWdGhicHJKaGdudUdySjZVTmRjVkQ5OFBRT0JOWjFa?=
 =?utf-8?B?ZUJwNEJqV2NNbFRONWEvYmNORVUwYUVIS1NkTjNrWUdYZExuUDdjb2t0bmFF?=
 =?utf-8?B?MTFMZld6czRoUWlaVzFQdE5LVXNSRVBjSnBIRVNJSFgwYS9nWEVOYllXdzJV?=
 =?utf-8?B?b0VWTnl6WGRLa1ozekFoQmtFVVZNQ0FYeFA1eUVxeGwzNTY5Nkp0TFc3UTZ5?=
 =?utf-8?B?eUtsMERuNXdCbUsxcUNNMzliNkswM2U3UEhzUkZOVXVYWk03RkhOYXQ4cExs?=
 =?utf-8?B?OWJaajVMSXB5TTdMQnlST2tWbkVVRCsrTzM0TTRjUmdKSlM2SHVYK2pkZTlu?=
 =?utf-8?B?eGhLN21URVk4a0M3dmVYRXBzemduWERQbm91cG83WGQ0Qzl0WUNVM0ttMnBH?=
 =?utf-8?B?bnpUYVZuNG8yYW1oMjJ6OGp4MnQyZlpvREYxYk10U0VnWmVpWkdjNXE0SFBZ?=
 =?utf-8?B?VGhJV3NJeEV4bUJ5MGthQ0dia2RwTnN0cE0xN0ZwcExYbEVPS08wQkJaYzFm?=
 =?utf-8?B?UTdaNUJSNGFuZG9vOXZEblpkSjU2TmJZMU42aHdkdlRjUDJCcnMxWGZTY0M0?=
 =?utf-8?B?Nzc3QThoL2dPVlVUbmRZekZQOFR5T0ZFcDB0d2tYKzNZbjB5aTNwK3BWR3RD?=
 =?utf-8?B?TUJaQi9LQmc3alJ3cElPVTlPRHR1a2J5bGpQK284dnlWQWJtTWtXa2ZlcG9S?=
 =?utf-8?B?amZlem5YR3NCYmtBem5uZXNWTGU1VVBLWGVxNlUyNHUrMzF4bzh5U1dxaWN5?=
 =?utf-8?B?K0REOG9nNGI3ejFmaFVkZjNnQkpmODYreUpJa01VUU9EZTJ0b3BmWnVkNXky?=
 =?utf-8?B?RmhHTUhLNk95TkQvZlQ3YXYwVk1XVWlsWHpHL2JmUkpUOU9OVVp2c0tuYWN2?=
 =?utf-8?B?OGk1SWVweDhwb2hnOUl5ajFQWDFSeDZRRWlNQ0ZZYlVoMHdEZVdiam8ySEFJ?=
 =?utf-8?B?cUNWby9HTG1hc0NUWU42eEl0b2c5MUhUcGRJWFlVTjdmR1d4bDhUdlJNUnlx?=
 =?utf-8?B?eG4wWGJ5bXkwWlk3TCtZM2ZoNlhyUnNGOVhCcFh2STRLdnoyeGI1S2ZRMXVN?=
 =?utf-8?B?djlxRFdhWTBsbU13Y2V0VklJQ0JFUUY4YURibXd1d3pQUWptTUhJNVlpYUVq?=
 =?utf-8?B?WURXMUJjalhDalZQVS9EY04xV1YwT0ErcEFWYUFpWFQwYlUxOXVKU3pWUnVv?=
 =?utf-8?B?VmdpZEVVRDV3cUFLNlFSc0RXQVF1emdtQ0p1QmQ4MW1NMDZNL2F0WWVoS2dm?=
 =?utf-8?B?SDJUNkxJK1R2Z2d1ejAvNW9VdnRKQ0xjREdvRS9SajhHRXFSOUQwc3dkSFow?=
 =?utf-8?B?R2h4S3NJQVlTSkpmY253UzlTcm00Z1lKVWpBRWc5NVNhbHd4dzN6ZkFtWDZJ?=
 =?utf-8?B?ekEvWVhreDJCQ0tuV2VHbW51WnkvY1VaTVUvQ3ozVzlYbVVzQzc0dkUvMFVN?=
 =?utf-8?B?ZlZZNkExZ0ZlNTIrR1hmMDNXV0FjM3l2L1NhTGJQbGRERWl3NmFiZ1FmVnZG?=
 =?utf-8?B?QWJoYldxMzEzSkNwYmdCOEtnM2JXZ01qQWhtZ09rcVIyZTRqdCtMdTJHbm1h?=
 =?utf-8?B?dmZhMXNGYVFWRXU1bUJHVWpROFNyNzU4OFR1OFBFeUVjUWo3dTVsdVdPWDhW?=
 =?utf-8?B?eXJHOElKYWZpd3F6dFJxVmt3RG5ZcklOdzRoTFdVSU5jc2dtMEM4RFRJb0Ex?=
 =?utf-8?B?aHExTW81bGNIWFoveUhNcHNrNzNwWktVWnpqV2pqTTAyVlZSL0lIN1VtRVZB?=
 =?utf-8?B?Q0w2cnQrNGxBQk9PV1BDS3hkR3ZMUVpuL2Q5OHlPMmJGMHJKT0N3WjZDK0NN?=
 =?utf-8?B?WDJJV2xHdjJWaDVzN0RuRFEyNFluZWR0UzN0YVBOY3JZN1QxM0lGWVN1dzU1?=
 =?utf-8?B?S0U1SFFscWxpSzE4RzVRNlVlZzUwR0NoamR6QjgrdXJaODlWa1BoR3pmWU1x?=
 =?utf-8?B?dU9MbTFlZVRETWpwRFZyRzBndEFSNnBXMHVwUmNmQ0txanhjZ3pINW5qVzUz?=
 =?utf-8?B?K0t1c1lpTm16Qk9vTndCOEorYmduVGt4NFc1cDhYTkt0SUo2NEFoSllNa1ov?=
 =?utf-8?B?aUdmakpUT0F4MUlEMkpxS2JpVlhpTU9pa2hkNWNPbG1Fd1RNVUFPSHRTNVBP?=
 =?utf-8?B?NCtLT2VhNlo0UFh5OERhb2FFQ2JRRjU0alRKK2hRckROMnNQUzQ2Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16e8e17c-52f3-4a06-8119-08df5cee6f9f
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:05:25.5282 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RKdyCobDrukFJZn5dMn7eSdVR0A1ruZJaCyfsSbSnnEcERZC/6ckea7EilysjiKb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFD78AA37BB
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 11:56, Padmarao Begari wrote:
> From: Prasad Kummari <prasad.kummari@amd.com>
> 
> For 100 MHz < SCK <= 150 MHz the ZynqMP path programs
> GQSPI_LPBK_DLY_ADJ to 0x23 (DLY0=011). UG1085 Table 24-14 and the
> Linux and standalone drivers use 0x20, as DLY0 must be 0 when the
> loopback clock is used. Program only the loopback enable bit and
> drop the now unused DLY0 define.
> 
> Fixes: 22cca1730ec4 ("spi: zynqmp_gqspi: Add support for ZynqMP qspi driver")
> Signed-off-by: Prasad Kummari <prasad.kummari@amd.com>
> Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
> ---
>   drivers/spi/zynqmp_gqspi.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/spi/zynqmp_gqspi.c b/drivers/spi/zynqmp_gqspi.c
> index f572f2b3f15..c5b2a85d3f6 100644
> --- a/drivers/spi/zynqmp_gqspi.c
> +++ b/drivers/spi/zynqmp_gqspi.c
> @@ -102,7 +102,6 @@
>   #define GQSPI_LPBK_DLY_ADJ_LPBK_SHIFT	5
>   #define GQSPI_LPBK_DLY_ADJ_DLY_1	0x1
>   #define GQSPI_LPBK_DLY_ADJ_DLY_1_SHIFT	3
> -#define GQSPI_LPBK_DLY_ADJ_DLY_0	0x3
>   #define GQSPI_USE_DATA_DLY		0x1
>   #define GQSPI_USE_DATA_DLY_SHIFT	31
>   #define GQSPI_DATA_DLY_ADJ_VALUE	0x2
> @@ -380,8 +379,7 @@ static void zynqmp_qspi_set_tapdelay(struct udevice *bus, u32 baudrateval)
>   				       (GQSPI_DATA_DLY_ADJ_VALUE <<
>   					GQSPI_DATA_DLY_ADJ_SHIFT);
>   		} else if (reqhz <= GQSPI_FREQ_150MHZ) {
> -			lpbkdlyadj = GQSPI_LPBK_DLY_ADJ_LPBK_MASK |
> -				      GQSPI_LPBK_DLY_ADJ_DLY_0;
> +			lpbkdlyadj = GQSPI_LPBK_DLY_ADJ_LPBK_MASK;
>   		}
>   		zynqmp_mmio_write(IOU_TAPDLY_BYPASS_OFST,
>   				  IOU_TAPDLY_BYPASS_MASK, tapdlybypass);

Applied.
M
