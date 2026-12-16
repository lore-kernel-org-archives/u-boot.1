Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB50606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=diUI41dH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23A5A41021;
	Wed, 16 Dec 2026 15:31:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dzJv5y1mtkb6; Wed, 16 Dec 2026 15:31:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 172AA41008
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797435091;
	b=QxiXZjH0/CkdfbMG/kZUd6qzfF9a3Zgxry80Ei6yz4735TzMZGxZZS8UBGON9vB2tBQ4
	 u7nlKO8Q9RRkYEZMZbtYpOyn0Y6jpIUZhX3ENJKjkuQL9bGJ3cydbJNBcOGr9Q6ru2SSn
	 uUR4tU/y5lqWPB5EH66C7JFvK6OtbaavQyt+h5yeB+VorqDHdZxchPLNUA6+t5oGrWNa+
	 V5qZTa/zuxJwKXoZrfkloqnN9V5oStZKiaweZDiS7NDGyrFyVZqYAVFLknNUU0M81UrJB
	 cSCHv7SqPIz3aY2Fc9eQ5vcvd7pZaeDhyJVMIKN4tzInk0N+gT7F2kOyfhPSXj2iXfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797435091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=R7rzl3yRzigliMM6ZXAtkGYUxXYNemDWDuMIZ5VQts4=;
	b=UdrxU3LqqLKfV5sBPmcPl3RgYAQqV6nWUN3ei0Rh32mXgutFzz0MDH9whjGDsid30veo
	 deyHWQ9eatoBjchNj/9ED4tTYd0b0BJkJRtyUz47UH1za8hVcTyr8SUlF8dL4E3rVZKQd
	 kPRUNv5Mo3lZpvajwpFOx2R6e0kbieyyI6Ntp9KLtuPq89GJ0MSd5xV9b4iWMhuXM3eMl
	 f3xuvQC+tlV+5l2vhCfOP+ykzWLce4ysWLqNLsgpXnqE0dymgInvgjdbTohhHBX135GIm
	 3PZBxKD7Lxi0hcJgKJXFH0i8sQmgylxFWULlHJVZWswNBS9iXrhYxdRIwkSUXH/Mp0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797435091;
	bh=R7rzl3yRzigliMM6ZXAtkGYUxXYNemDWDuMIZ5VQts4=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=diUI41dHB6UfCrgue1LhIjFSFiQXVxvB9y18fXVnwAKVIkyokSb0Lt+O1N3vBE5Ax
	 lGYu6yEkHnZC8qEXdtUC4XbILpAhPjepfgKzW6Sy+SJ1wa27MS+rHeov+JTz/BgzOd
	 atRD4bDn2rasIZ0tz0QreCk7jnEZiqE41ojy2GiXHnm2ELgEGcCHyyC29BRl5Gmsk1
	 aW6QP+FnLyZcQhGpF8w/y91BzTO15mAFchv83K7waEebLhg6h4iEVbiL4vWnR2yatz
	 U2jVKUHo8LkdyhtsE0YzygeSDT7JT5MXdLgBm50pXENpjVIGNwtSy73m4+Gf7dNl7B
	 6r8HBzoScXF8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 172AA41008;
	Wed, 16 Dec 2026 15:31:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C39B025C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:31:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B55F18215F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:31:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QddtU2cfmszl for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:31:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34E2881FA8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 34E2881FA8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:31:25 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11022126.outbound.protection.outlook.com
 [52.101.66.126]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-81-xaTWWHRrP2Klysdg2D1pXw-1; Wed, 16 Dec 2026 15:31:21 +0000
X-MC-Unique: xaTWWHRrP2Klysdg2D1pXw-1
X-Mimecast-MFC-AGG-ID: xaTWWHRrP2Klysdg2D1pXw_1797435080
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by FRZPR01MB13019.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 15:31:15 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 15:31:15 +0000
Date: Wed, 16 Dec 2026 16:31:12 +0100
From: =?utf-8?B?QsO2cmdlIFN0csO8bXBmZWw=?= <bstruempfel@data-modul.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
CC: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Lukasz Majewski <lukma@nabladev.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, Xu Yang <xu.yang_2@nxp.com>,
 Jason He <jason.he_1@nxp.com>, Jagan Teki <jagan@amarulasolutions.com>,
 Raffaele RECALCATI <raffaele.recalcati@bticino.it>, 
 Simone CIANNI <simone.cianni@bticino.it>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH v2 0/3] usb: ci_udc: fix a crash on a mass storage reset
Message-ID: <ayKs2aPO82qoC90d@DATAMODULBOERGELINUX>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
 <179724239994.502074.1981533397872154223.b4-ty@b4>
 <xhkdb4iceoo90.fsf@mkorpers-koolstof.csb>
 <ayFwka4Vukm_kQcH@DATAMODULBOERGELINUX>
 <xhkdbpkv1ms7f.fsf@mkorpers-koolstof.csb>
In-Reply-To: <xhkdbpkv1ms7f.fsf@mkorpers-koolstof.csb>
X-ClientProxiedBy: ZR2P278CA0036.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::14) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|FRZPR01MB13019:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2dbb1519-b98d-4910-b0d9-e3c6df5ce8f4
request-id: 0db9c836-887f-4934-6e27-08df5b899fb5
X-MS-Office365-Filtering-Correlation-Id: 0db9c836-887f-4934-6e27-08df5b899fb5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|10070799003|1800799024|23010399003|376014|4143699003|56012099006|261009223027099003|55112099003|22082099003|18002099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|10067099003
X-Microsoft-Antispam-Message-Info: KknhJ9J2o1TrkKrXvA2IHw2/EVA+m/IgrtVEdyCWnk89RVR6MQA84pC0J8c28GW9sjNc6PjUa4D/ECamzJIm5TR8AV3sNz+BajcRkR9P9k5SCnPoSZCmOJX8/me9a17xrqnUv1TAu51V4K1w4x9ABCbYCsnOPXmH6zlkr2m5kRGcfRuFsddbyCzYVleSje5kvvOB/Lzu/2xkdRzig05dp8LiXNzb4Kav0y0u9UmUuA/WWOfovnNw0OjhOy+PNUTRmstucv5hAGRtHupX9NJsIhY5EkE/VZuvtVMKv4tkLxnDuPiQllEMhTY9uSwuiLdXE1EB1BlanX7Ws7mC4+FHyyDhtwbzicPwTVxU6YV74Bv/qVdjGvowy4VWfhhr7XA8CkaQlEZvqHAaMyqSGS0tHC0Zg//ZXo1xn76NnAtsYPjgfWO9iM4ZfcI3VLCcp5bJSwRS2BvKMeMIsy0z9gSu/jXpxCdauYmH1KApsCaEH25wr+r2cdau6CEzyqUA5BH1bWa+R4LVxoQs+PoRaRo3mkZy9Rkg8C7sCtGqaZLa854zN8LYG6W0q7ar9rRWDlhpLbvy4jG6bxRwgSSU6wqZI+nJP8zYUqIrKXcVyMHHvltbvndJK+cN+0hlnyVOMotG
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(10070799003)(1800799024)(23010399003)(376014)(4143699003)(56012099006)(261009223027099003)(55112099003)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JBgQ4udQLZylZuVVCAa83bbmBfjAM8HbHEECaUWRW5V8lkGHbvRxTxKZOFtl?=
 =?us-ascii?Q?gbU9P6R0ru6Y1C2h4QchqzpMvbn6KlKG2m2YPhIR36dwKUsmg3xXzpDwLhRq?=
 =?us-ascii?Q?x9OHjWQ12oqsFI+Ujb25afBKhKgA3xC7J4xX9WgA4FlOmhS1F123/u+lNOic?=
 =?us-ascii?Q?fb0/2acIGe2YotJusMBEqjzxqYwo9TEuKD7CkKAamK/EBoMxhVdU98JeNLD4?=
 =?us-ascii?Q?wdsddcn7ugDSWBZNkFrq5a1E0cyU86TP7VFmm5KAHojSYkp/DBDt/O9Zho1T?=
 =?us-ascii?Q?tYqmP3B/DkoOKXPrbBYzQSIfN/KejgQ3GiYHlvAC5BV/L48FONMnSKtrHG40?=
 =?us-ascii?Q?q6OvpcrWMy/1K1L+bgkTt8BFLmHXeP4Mkv+18E36CV/MtsKrUO2li/5jtylA?=
 =?us-ascii?Q?CPKf6R8T/7rECbvCSFR7JWMPTkn+S2qd53qUHWyi9WKaeHaLbUDnIVEQ0yCy?=
 =?us-ascii?Q?GA7cTGHft270qxq7stUsxQ2cy/Ce+agYXrN60ZtPDgcYRzURvCrxc1s/DXOD?=
 =?us-ascii?Q?a8QOm1tdCDMTgHDqgqfSN8WmnIwy1KQuHDSJN5qx65q3Q57GB55ss6J6m8th?=
 =?us-ascii?Q?izgf7u2DLfDYE642ynOwb5TUKCq5+ZE3ckdioxfdi2JbMOeEbDdD15jDGnW9?=
 =?us-ascii?Q?ovQcr3tgpju4WwXtzhDynihJwQiHUTY3W2/GWeHThdE8cYIdaDyNNNUq+Yio?=
 =?us-ascii?Q?mfE0gEzgZkYguZCIp6PuV3pVSiJ8V72ykr2/B106Nd3Zm2GMxodBaQHIvL9n?=
 =?us-ascii?Q?s7KCvi8e+eqHZQfQW2nt2ckOR7/VRYnWWGsf3HpbX5xM0lfh9DAjXPXvWhoA?=
 =?us-ascii?Q?G+3mwQ/FlwwhB+v7IRw1K99te/y0o/XQlcsT9m1IscGcvFHSL52JxYf41R+O?=
 =?us-ascii?Q?YY1SjcxnnLey1crXJ+EeO2+AfyQ298ihB2fW+gHGeGL0xdhp5/tdEJPcpc32?=
 =?us-ascii?Q?eReulMrDyJCz8vUCGz4SS0WOnIRt/qgSUS7JqnfSXzdvLzDgwrDb7rrV5vJd?=
 =?us-ascii?Q?Bca/no0Df1RTHRctFnjh89o0QNh1On082hsTu+o2Rw8nxS9xVTsBMsUaa3YQ?=
 =?us-ascii?Q?R+86D8Y3kjh29P+ibq5shURk/QOjzQQsfJFGqlB1WaM7syiGTioztEtQTifL?=
 =?us-ascii?Q?4dsW+aXTOEbstvY2Yc3vQxqDTg7/6U1UDM9ucdafsrOB6k4fd7xdXg3AS9Xy?=
 =?us-ascii?Q?Vds44aOHlY4zjgNAnONEAsKtMOn8rq72spoTGHb5bITcnHtqcSkHcDhRGQtr?=
 =?us-ascii?Q?5XX+qjebEdT1fSlAsNQWpDxCukTCxLKkpIYSxqmb5jo+uBslPjR40GOXIGQJ?=
 =?us-ascii?Q?lIEBxJxx5N1ZpcBasJPzjpdKKUQJ/6vezsFT/OhQFlwIF0jlVFY+ZFFkJ51Q?=
 =?us-ascii?Q?+15zmGq4C72ZZL+NLhwxlbvRcbVnSC/C0Gc9G6F2qiZSBnF6hw/1eweOZD7o?=
 =?us-ascii?Q?AzY27Cjo8QqWrwyr0nFBcSqVrSbXBvZVs/Vif/yk1FftV4sXEdQtQtbhNCVe?=
 =?us-ascii?Q?hXhJjTW8e4H2ET024FZ2UZLimHt0BlpMlgdQzSKRTs7bC9fjaJ/ooDGynOt4?=
 =?us-ascii?Q?FgQLr0k7dEzbhBntKla9vlne514ybeDyjY/KyT2dyQSE0yNr1ZUoidaguCFl?=
 =?us-ascii?Q?2yEk6DFLhcKZ1MYEFjrkHlk8kXBDotSY9FdNTZhzdQsVGvdwtaV59iBiqnBD?=
 =?us-ascii?Q?0qoyjOnO2ZJ8NAOwLFt9FbZCgRZorzVkzbtbEg+8SSq701OrEzoHzGOszTXv?=
 =?us-ascii?Q?RcWGg+aRnTuuXBFnUTfOtkn5Bp04EpzJKRkUy7ZDW7ibXhaHqy3r3/2Y8TmR?=
X-MS-Exchange-AntiSpam-MessageData-1: YrCkYMbOrw/Fy6jxw4DN5kiRDUpNhoEncvo=
X-Exchange-RoutingPolicyChecked: K1PPKRi5i030n+Sas2q3FbhHq7/gwWVfRhO/3eAfYQiMbkwyFiaV/Ce3jnZivcMNOIwc8xeDfmL1VUTPNRKX/1Ykg+0Wo8Nh+VKekQ3shcsvKmvYwS6vbzaJONbi4QuhAXs3xl7SrWpdUycjBecQASH5xnz2+FXA5xWyfT+fDdLY0+87myetH6ixbScxJL2m0CdS7kJS2RQdiUGxJ8/n0wg/Oo60w8eNjeHKcjybP7Z5ocI4uGci1WnnB2JdA7FK8ffAvbDfyhJrheTsQcR4uVuT7r39eZ067GMGoxkbfKnd91N50vFVoCUzc5pVs+iIx+flgQorinHf403STNBaiQ==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0db9c836-887f-4934-6e27-08df5b899fb5
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:31:15.8682 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 85tMem+zcr5RUfPth33PeubwwgQPe7WZmRZ6gQD6gpC/x/ljfz3H5RJYdak91UZmC6Bv2YuMl0xHRocnGKvfqb4nWeNOLfj2ilq4+Rj4KTY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZPR01MB13019
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tXwntQ8lZac674SV60Pz1ZF6iCLvcFMgeXYM-qVQN4M_1797435080
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Mattijs,

On Wed, Dec 16, 2026 at 11:32:20AM +0100, Mattijs Korpershoek wrote:
> If it's possible for you, I'd like you to submit a separate patch on
> configs/imx6dl_mamoj_defconfig to disable CONFIG_SPL_CRYPTO. This does
> needs to get reviewed and approved by the MX6DL_MAMOJ BOARD/ARM
> FREESCALE IMX maintainers though. Please add me in cc so that I can
> monitor the progresss on that patch.

Done, you are in Cc:
https://patch.msgid.link/20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8823dc=
76@data-modul.com

> I've added them in cc to this thread for awareness as well.
>=20
> In the mean-time, I need to drop this series since I can't send PRs to
> Tom with stuff that breaks the build.
> I'm sorry about that.

I understand.

> I'll monitor the imx6dl_mamoj patch and re-apply your work as soon as it'=
s possible. That might be
> after the holidays (I'll be away from keyboard starting 18/12/2026-02/01/=
2027)

No problem, thank you for your support and for keeping an eye on it.
Enjoy the holidays!

--=20
Best regards,
B=C3=B6rge Str=C3=BCmpfel

