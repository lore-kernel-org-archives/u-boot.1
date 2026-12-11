Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39C7606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nm++5KTK;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=LFtkdKBX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0A2C80FF8;
	Sat, 12 Dec 2026 07:02:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8HLUrz0VWzEP; Sat, 12 Dec 2026 07:02:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 249BE810E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058946;
	b=ct2aXji8w8nAwzAms+EjJ1YYV5+RQfq9vp6CNMjpGBeJIPEnKq+etlLHuMZslyGBhKAz
	 zgm33CByqDAjnqYW0OZ9u6RzbYFKhTHEN0pCgLfBHISZE9q4G6Rpafg9pz2z1DWv24V74
	 IPWXLunMFzYEk1GVFifD8QzZFH+eWRLWa/YOXc0QeoYqwI88ratfq4DzCU832eXvMOcZw
	 Na36epWZ+D0XLGYoa6JAgrHU/8aVIXuyZnOSIfnpGGHnfr1NIapIT1aszbnzomoJsxbNc
	 VqhMzM65sDuaJkgkjbNeHOizFYVaW0M8crOdyp5a9UidsbhPI+rf0P8a3ozh9xX7SuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6vbnE4CsP+UqDGEuCHaFThUhsnJrDirtXcuIjmwURAU=;
	b=Rdp1Wk9ugbQgr68m15PSNLLsu6sujp7x8rQikw/ALYls5NCm+82rCn2fF+d4R/D1ueFf
	 Th7jx6Sn643g7EXuSl9YMDPrl9sstkspU35CacdB7EuXOwufd/V5/G+/Rm56outih545V
	 UjROfBZ8QaXhzV9sDMJ744LppuO+lYxcPhuhhiSM4wUyiX2MHDn/S5vYlJF4eHb432/D8
	 dpqGtTetgDnOTeTkjsUkVEeP16A/2L2oolQZFvw/xdIxq6Gq5NClibgOCE9Q9GSz7/iJ8
	 6Uk/nbyLGCfHD412n5CS4PcsMFKLsqMwRFwizPxSk5QQMHQuqMYYSYUVlVBREueqhnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058946;
	bh=6vbnE4CsP+UqDGEuCHaFThUhsnJrDirtXcuIjmwURAU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nm++5KTKJsiIKHFdhwZ3ndk9KO58TaP4xS3tfDHea5GxB64dCrQeiDqdwIQDImxq+
	 It03hE+ThlHehgALmbNjUHDimGnmy5/2PrusuF5UlfzehATtBCBeXXcU1lPmF8p9vz
	 hF5MGZuSYOPZFTL0VZ/VV5OTMvSzjLSyiMjPVtQu5zOgUJS3K4V8n/pztacWx8E9+M
	 I8Qa3gN4OnuczQb+G9ZTb+84ggwJnUe/iR+RXILkht+ARyH6XC0ELYtwGZCaIHPFnM
	 Qu85JHUE67DfejdudYuKT43kJgludWCIrLsL8I1FerTsBqgGTTnWqLLbh9QsjHJYZg
	 A3+WidervUCNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 249BE810E4;
	Sat, 12 Dec 2026 07:02:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E7B91111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:24:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D9B17400F2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:24:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mCSnbAzHMO7x for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C81EC4007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=LFtkdKBX
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C81EC4007C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6vbnE4CsP+UqDGEuCHaFThUhsnJrDirtXcuIjmwURAU=;
 b=LFtkdKBXwzAf6UhViFQhw4GuYKiMaHLMuMAqzWgYwXiK3V8sResSIm5uG471P5VuK0OBuphX87y5ZsNGI7aWsbveLqLdEF76rjnPJDjZiJCjSGTZWm1hBNnGWj8xVgGVI2Sc2PxP3YlLEkD0iIzS96bZXJLi0MK7Zn5Nex6o5+Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by AM9PR04MB8469.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:24:13 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 16:24:13 +0000
Message-ID: <9e2fec63-65e3-4399-9f54-0c57c05a40e1@cherry.de>
Date: Fri, 11 Dec 2026 17:24:10 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] rockchip: Define the env memory layout before
 rockchip-common.h
To: Alexey Charkov <alchark@flipper.net>, Simon Glass <sjg@chromium.org>,
 Jonas Karlman <jonas@kwiboo.se>, Kever Yang <kever.yang@rock-chips.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Coia Prant <coiaprant@gmail.com>, Chris Morgan <macromorgan@hotmail.com>,
 Frank Wunderlich <frank-w@public-files.de>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Andy Yan <andyshrk@163.com>,
 Liangbin Lian <jjm2473@gmail.com>, Joseph Chen <chenjh@rock-chips.com>,
 Tianling Shen <cnsztl@gmail.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>,
 Chukun Pan <amadeus@jmu.edu.cn>, Klaus Goger <klaus.goger@cherry.de>,
 Heiko Stuebner <heiko.stuebner@cherry.de>, Nick Xie <nick@khadas.com>,
 Jiehui He <jiehui.he@foxmail.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Peter Robinson <pbrobinson@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>, John Clark <inindev@gmail.com>,
 Deepak Das <deepakdas.linux@gmail.com>, Alexandre Vicenzi <linux@alxd.me>,
 David Bauer <mail@david-bauer.net>, Xiaobo Tian <peterwillcn@gmail.com>,
 Sebastian Kropatsch <seb-dev@mail.de>, Ilya Katsnelson <me@0upti.me>,
 Niu Zhihong <zhihong@nzhnb.com>, Suniel Mahesh <sunil@amarulasolutions.com>,
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>,
 Tom Fitzhenry <tom@tom-fitzhenry.me.uk>, Loic Devulder <ldevulder@suse.com>,
 Chen-Yu Tsai <wens@kernel.org>, Levin Du <djw@t-chip.com.cn>,
 Fabio Estevam <festevam@nabladev.com>, Akash Gajjar
 <gajjar04akash@gmail.com>, Maxim Moskalets <maximmosk4@gmail.com>,
 FUKAUMI Naoki <naoki@radxa.com>,
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Banglang Huang <banglang.huang@foxmail.com>,
 Eugen Hristev <ehristev@kernel.org>,
 "Matwey V. Kornilov" <matwey.kornilov@gmail.com>,
 Jianfeng Liu <liujianfeng1994@gmail.com>, Lin Huang <hl@rock-chips.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Elon Zhang <zhangzj@rock-chips.com>, Joshua Riek <jjriek@verizon.net>,
 Johan Jonker <jbx6244@gmail.com>, Torsten Duwe <duwe@lst.de>,
 Heiko Stuebner <heiko@sntech.de>
References: <20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net>
 <20261023-rk3576-load-addr-v2-2-d2a42a1e90df@flipper.net>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261023-rk3576-load-addr-v2-2-d2a42a1e90df@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI6PEPF000001FD.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::910) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|AM9PR04MB8469:EE_
X-MS-PublicTrafficType: Email
client-request-id: f61ac8df-4bc5-475b-8fe7-2198d3dde33c
request-id: 25170582-3ea8-4ca9-ebf9-08df57a331b2
X-MS-Office365-Filtering-Correlation-Id: 25170582-3ea8-4ca9-ebf9-08df57a331b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|7416014|366016|23010399003|1800799024|376014|22082099003|10067099003|18002099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: BngblZbKQmE7F7Z/3QQUkOwsuxPapOXDFgW4XYYAV1CBVImogIA6d8V3ntVu6Kq4a6no+yXx3+uw8GeGrdR6S5B/dFjr1pc1tqc3eQYs+KEEA5bEc4OJlaL1+hRQVTUys5tshatc+w4x3olEabQP56vxiZVVHI88+a1Po1xcou2e/hAPRe3CXdKcc8S0WOFZokjATkUD42vaLv2tYCO9u1mpo1u9wEXeTnbU/y+KRR8v7aW7ph5eXy+/w9Oj1ZT1tJVVD/EwMNLverCKYftVxKoTev02JzcEpMGSY1pszui2lX8CLAMCTFPKdxXWH3xvpyfPXEC5EKbupmJJcupy7CBxFtasHgLjjMJ4AirAivBTuEA2z6wMgu5yAxxbQtA2yYeXMJVZYx3npb/4McqcqL5/hYydbE2lFYdQiACdmxzsu7gexIhaGe/HJFBGlH2vivF33sbQcm2yVKhOacNVuJAGRpM6oYf2RzWL0QpPnsIGyRAwgUgKBHbM8EtbHYkCIQK0SfQwA4ZChZIWW50WXZUbJyvBy6CRvHTf42zLR+nKDxmWj7BVFVY1WbXvqoo4HkOzUGgwFNvt5XJ/pexsS32W4Cexz1yKkKuCzMI3YWKqYmcGMSKdi0tut1SJwvuNmKiVt7y0AsxDb3s3Ry6mWwBTY0BH/3u+RiWoDl9d2mY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(7416014)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(18002099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUdReVZvcjlMQnoraEhIN3BwckFRMDMrY1BjcnVoOURiOTRqMzFXanZNckFx?=
 =?utf-8?B?MUMvaTVZSHpXdmFlVWpLVHZ0MmJ0cUkyMUYxcyt1ektMRm1ERG11TmtMcGxP?=
 =?utf-8?B?RmovaE5nNmI0d1ZhMmx0MFcvVlJySjU3TDNMK1RQUFY1THI3U0tCU1pkdFlo?=
 =?utf-8?B?Q0VqZWMwNjQ0WURKRjVjSTF5L01qSXRxTGF5V04xdlg4UThZMXQxWmpLbjRP?=
 =?utf-8?B?MWJQZ3I3SmpWR1c0U3AvWlYrTm5JRGdwU3VTYkdXdzBKNkwzd2xLblQ4d25x?=
 =?utf-8?B?S2VWeDU4aWRIeThqdUs1aGh4SWI1cUliV3UxTWFJdUhMRCsvK2tCZnhHOGJx?=
 =?utf-8?B?UjlSUWR6c21HemoyYmNLdlJjdHRmK3pmdTlJc2kyMnNWb2pUNHo0YXEwTHFp?=
 =?utf-8?B?Mjd4aEx3RUxVc1JlWFU0RVNzYnU5ZVoxTHF1eCtMYVViK0h1SXhVcU9nS0VR?=
 =?utf-8?B?bHVIMjZxYkVleU5zeUUza3JvV2JQanZXanVCd0NxZTVsQXlvdE5mWU1sUnd6?=
 =?utf-8?B?UjRLYk1DK0dFTXJxaU11aitLa2l5b21VcmRLSDAxWExKbWkwVFpnS1RBS1R4?=
 =?utf-8?B?SWlpZHhhUFI4SUZuMmRkUEhwTXYrL0VQL3liY1dFRjhQWmtIejFLY1ZybEdC?=
 =?utf-8?B?aHY1T0pHSmszTGVBa1VZM25aNExzV1N1TGd2STU1dEdQVTlVZWxIazE1TXRK?=
 =?utf-8?B?SS9YWlVrMURaeC92aTFuSHZwL3d2UUJlajhzN3U0R0h2S2FxN1NJaG51d3Q0?=
 =?utf-8?B?dUM3c2E5UXdpZ0RsRFIwTUE2TW5YSE9sdFF6N2ZibjBnYWp1TGpBMWpxL2tk?=
 =?utf-8?B?dG5iRFJSN2lzT1hqSG0yMnc1TEdnK0xjMW5ndmxYYXBOdUl1Tm9meU9vZnI2?=
 =?utf-8?B?WkdRMFo3V0c5YXJUYkkzWm1HeTRjU0lhaXN2YkhDaStNYkY2SE81SUVmeHVY?=
 =?utf-8?B?bmRtZEZVOXo4R29mVkJ3RUVzWUF4bDkvaUFBVzVsMFdVUkRWaDhRTlg2bU1u?=
 =?utf-8?B?MGwwU1hvU0toWjJyZ2E0ZFg4U1VVL2Q5NXB4dXdvTGR6UW1lVkVrMXptcXgy?=
 =?utf-8?B?RFJ3VmhydE01OGlhRHoxNkxwMEloUjZ3ZVhYNklaU0QrN1VaWDRFQitncTFQ?=
 =?utf-8?B?K2ttQXI3THJTay85YmJXSGJEVFNleERVcVd2NmFxYnBhcUZxNTRqTjJxbndq?=
 =?utf-8?B?NmNTRU5uQXlRZXk5d0ZNVVJDNGhNQmNaNlFzRXliNGhzb21CVUFLOW45WUJJ?=
 =?utf-8?B?T1NwcnIrMDVvWWdaSUNxaklLSHRkQ05CZ3RnMHphQkNJRUZ0UDNFNUlLaXFi?=
 =?utf-8?B?cEFBU1NYYTlUS3dYcXM4VlIyL0wzUDFuWXJ4WUNiSm5odjJIQ2Ivay9JZmRa?=
 =?utf-8?B?YTg1MVo1TzRNbzExQ2tLUmpZMWZGK2IwK3NhbngyYWlVamttbjdjVFY3YVJt?=
 =?utf-8?B?ZHRGMGU0NmxweUl1YWpvZ0t3K0ltUm03Z3lMTzRBVi9jV2FTbDVwUTQvK2ZO?=
 =?utf-8?B?VWlHRnUvb3IydjFTYUlFT0tOMi96VkZoOVNDVFNtMCtBbDJmclUySkRHV0ZN?=
 =?utf-8?B?bTVDd2FNMnBhMlg5RHpGZmtiY0E4ZlIxOEVOeldsTlJNLzkzUmgxVEdoRGxo?=
 =?utf-8?B?eXdIajJURkpzRzF1K2szWFhMSDJXYUVFQ3E3d2xIdTY4dmdrQjFrSEZpM094?=
 =?utf-8?B?NjQ5VDdxY2ZIaW9hMlZYVTB2S1NOcjhiMzk4RHJuZ0FUMHNIYTVxTDFXQVRp?=
 =?utf-8?B?aWtHK2pIS3ZtQWl6Y0gxcjlWdU9JejNtbEJrUHhZUXVCMDU4bG55aUlJZnUx?=
 =?utf-8?B?WHRVa1NSM25yQXFjbkc0bEY1RlF5MUNackEvRFBxblg4Tm9TdlprTHFLeFAx?=
 =?utf-8?B?eWdtWitKU3QxbXorS1Uwc3h5Y2RXN1RvVWFCMjNPUWF2eVFIZ0ZvckJRY1Fi?=
 =?utf-8?B?SWNzMWNBb2xtWXBOMENDZGViWERMU21VVmc2Q1dOanFYUGJPZ2V5S0VBUzFY?=
 =?utf-8?B?SHo2bHRrVGJLSFRvU2ZKUmNHOG85WFlaYjUrd3Q3aE5kZlZFY0xBVUhVb0FC?=
 =?utf-8?B?RjE3bTMybkpJRzZmcEQ3ZzlLelpNdHhEZ1Z2a24wNjRLQS8wdEpRdDhSOXQ2?=
 =?utf-8?B?MjhtVUtCSjkzRXFnZThvSjM4QktXY3BnelhHL3JUcUJyQ0cvaGZBcXc3NkZs?=
 =?utf-8?B?OWlYTWpMNWNwTjYvOGFoZmlmZUhJNFpxK1NGMlo4SGNac3ViQmJFMENGTlNQ?=
 =?utf-8?B?aFRDcHl4TWl5RUMrQWU0ZndSUG5BKzd0SEU2YWJwdTdQaDBSV01BbXBncCsw?=
 =?utf-8?B?ZTRKY0g3OUtTZFdLbGVaNVZMcmNEeEdjZlpSZGl5bnYwV0Z5MXFKY2ZDYmow?=
 =?utf-8?Q?rnBWWHAnq0ZIxMjK0S90xXc/foXrODHMQl9Y1xmBPQd3v?=
X-MS-Exchange-AntiSpam-MessageData-1: SeDGQMdcaiEQXtXF36wypAUo//xmQjgIQpc=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 25170582-3ea8-4ca9-ebf9-08df57a331b2
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:24:13.7234 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aipXIF3PQuDay4qdzJlFNW3T+intnLyd7H14opTUYGT/+Ptip4vRE7XQhi0akRSYltHYE7dCuDOrqQ1m2kRF2FM2x/GOPhh38hVWQd8sPy4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8469
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 10/23/26 4:35 PM, Alexey Charkov wrote:
> Move each SoC's ENV_MEM_LAYOUT_SETTINGS above its inclusion of
> rockchip-common.h, so that the common header can see whether a SoC
> header provides its own layout, and supply or demand one otherwise.
> 

With patch 1 and 3 squashed, this should be the first patch for v3 
(provided we agree on this :) ).

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Thanks!
Quentin
