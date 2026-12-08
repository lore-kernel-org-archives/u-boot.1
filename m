Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AF9606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wkw0MRou;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fYDeLxnb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37AE1810B1;
	Tue,  8 Dec 2026 04:36:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WYY1w55_Fz-g; Tue,  8 Dec 2026 04:36:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A9588110F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704565;
	b=CQsxC4MCSYM5CLVNYuCeUtMlma0krEPYI8jYw1JIr0HFNQpG7ZvxPM/6McQFPk3dQ5je
	 NHROQjyf3xPc9h97cKc8kVx/r9mSWYELVRshobclzAqdCnWDD++e6uiCUIXejRrhQGudc
	 H0ikWupqflZXVBeUCawsgpmPF/hnN/DBNv9O+P4ViM72hlrwAzlP7XR4RkWdChQvrkNxT
	 VHsnKDy0lm8msSg3UGJHNZg/ozSZU0nXQrVF5CnIqWTPbcSEjY7+KZazpu6B86eogCW+L
	 mNZL5r1PxYJ4Ij9OT1HuDJYYgFDRcnBS7FeWz/DnjRmm4RdpLca8lb4oDvrqxvYTPvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704565;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Wy3pHN6aPoXOn5jClQci6Vxo+O/Azsyz1d/DqegmTkU=;
	b=LKzyvWQZ+zyzg0xNmoRriFaCakdiOiKfJm4088gMNOdxzCVvEn9O5Xs/jvFIeygWVKpn
	 DnsqriU+gqZ1449mqp36aK9fAqb/eg9SOxSpF7bh+8GU+ftk4Tr0K6YPY6rNl0KSr1kOh
	 8iC7DkAwPS7xpXnDwColGd7F5rnPZapKBdFtXQbFpAAj5dx+2J2n7E7e6NcqqTuFBoOYy
	 +qsyFKlHMJYIe2i1a1Ap/fPHUh4JcDsrGM/KpU73rOrmNNDZGK1urRvQqwN4JSxPOoqIE
	 ldY6/g3Y1sW10SBI33q8bV0o/urLjEpA+8AsLTqxpmlhpBQl0e6um/g0a5xVQonb2nA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704565;
	bh=Wy3pHN6aPoXOn5jClQci6Vxo+O/Azsyz1d/DqegmTkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wkw0MRoudqdrL+VY/oOXMA840DSpJTfrqF4hboclins4rhUGQEZ/C5UjDytyymCFM
	 nMU1uu0dKn5vetqMIsJJRkGd2h4EOkA4Eo8wUptlRrJbXJipBvRwGccpeBxCTmJ7nd
	 9pQUGrSMNHjZBGnRAc0waX8Zr9b18Qw9S7lTxFSQKgSld/rZQxqr8b+Vw+WNN7ZJMi
	 qUDpvTRdP2SHS8lZWrQngxyKOYDBdTdVhDR26sVaIVr1eAZ7Cb9+7zaLRHoVxMzznb
	 fH11hzLDN6dAo1nM5/t0LyFuACz/bjdZU3NPXsPbXAK6tbttRYXToqnHI6AIUjHv/H
	 u8Yp0CsE7/pdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A9588110F;
	Tue,  8 Dec 2026 04:36:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0376F1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:53:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DD0024062C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:53:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HzGPJx6VANP6 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 03:53:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13FFB40674
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d405::;
 helo=ty3p286cu002.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=fYDeLxnb
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13FFB40674
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wy3pHN6aPoXOn5jClQci6Vxo+O/Azsyz1d/DqegmTkU=;
 b=fYDeLxnbsQ0Dp9ZUvDrZt86qJS02EDMA8PrkaPXdr1pjPhRpWoo6L5vPdovnYvYw4ayX9FwHJY+ZA77A0C5fIR0JS1XsqSPaNFWhd4Oh+9DLDxy6x4l/oziPSaXJnICZM7zWhfuOwKQ7JOkTP+0Oyikwx/cWW0Vp+7lKtIh5kjKPck+Xa4qEL1bDUqtwjR6NXhJ5HDjAZFIxuprxUwvI09SgbM6uV/D5fRerQlQCbT7vWvSEDGYrMmPlqsPO8cy3KgOYFj1dC+qhw6QKEvrZekV59uQD+hghtsheL/Sdg8y2WCbaG3uJ/PVmFRW1qxwYRX/RQneSaOKkbM3u/85QOg==
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com (2603:1096:405:2bb::8)
 by TY5PR01MB18594.jpnprd01.prod.outlook.com (2603:1096:405:3e4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:52:56 +0000
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39]) by TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:52:56 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH 4/4] rockchip: rk3308: Retire active BootROM USB IRQ before
 leaving SPL
Date: Tue,  8 Dec 2026 03:52:20 +0000
Message-ID: <TY4PR01MB157773DEF7247B593131025B5C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0003.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::16) To TY4PR01MB15777.jpnprd01.prod.outlook.com
 (2603:1096:405:2bb::8)
X-Microsoft-Original-Message-ID: <20261208035220.476628-5-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY4PR01MB15777:EE_|TY5PR01MB18594:EE_
X-MS-Office365-Filtering-Correlation-Id: 8deaaf7d-2820-4b50-68ab-08df54debe43
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|37011999003|24021099003|15080799012|19110799012|8060799015|260925184616899003|25010399006|5072599009|41001999006|51005399006|40105399003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?qsG3VGcyAj/F/xG3FZp4SYxQOcZC45H0XceCpHTRL4wuMH2dusfnuBB0MS3W?=
 =?us-ascii?Q?eK14Ir58BSpuJiZ5WTIZyeGGuR6rhLIw7oGWbJR0fbcRLqgkhQ1TfHYsV1b9?=
 =?us-ascii?Q?rJXsI3fsTGTUVXSjZngMRJPMUBYNatBFMJ/G5O0eKrrTgYjkVOJzYFpEVJil?=
 =?us-ascii?Q?ov4Xb/Ml3K43Nh/8zcS0J5qxaa6pbka4Q6GJupikP5xpVK8QvFgiWuiyiNIv?=
 =?us-ascii?Q?DFrW/VNzYbyfGsM/fDceXR0V5lrwSJOpLqMUg7HhAD7so3VII7FIT0mHNf1n?=
 =?us-ascii?Q?c9jq4i4ugF1rr5LfUGzBpO8A7JXQhfkp0k7V8XlR8glFNDWp62gq+vkaVypR?=
 =?us-ascii?Q?OdDTVDV49j6lq8lT83xCpWFUTmsgkKDlxCEN0HOHWS8OmtxPftdUsaMBc0ET?=
 =?us-ascii?Q?0S1wY/whYjRdPW+y7+MUedIs1iE/13Dlq0O66BswiQ1u2mgaEHdPmcROuk0k?=
 =?us-ascii?Q?WYQLmqtuHRo3M71t2dPZob9rxPYOdVmwuARygCRmJ++sJajQtSCxudoKpZZI?=
 =?us-ascii?Q?F6qzsRhI3x95sR1feeQggz1f2yntyvoPnnjJNqEvknDO1dzXthd6AN0EsYjS?=
 =?us-ascii?Q?wcgmKJPZjjOixvexzFD2N1NB43NfNQr+j91Yqqw4Xtj+UOhKXXACJGR6vKu2?=
 =?us-ascii?Q?DyOHcLO2Hu6ZbRCDZUSIl4pQf0J0wXtULqxd8/eQkKrKk2ErLp1hHc92seN2?=
 =?us-ascii?Q?/Qj/ZL0EWCBtTaGKxVRZnVrDUN7PfGnBcnhR832X+4/elYfze1KNUlXEuVr0?=
 =?us-ascii?Q?e1mjrdFsFrhQGi3gGowzDrkN71G5+R8CSnL/OKQ97DDEOVGobS6mL+p2FhPA?=
 =?us-ascii?Q?7T9F6qaJXj8ZEFyXj6b9UTYmNtk3m338sNzJ3i8sh/cPp+p7Ipjam3OAi8hM?=
 =?us-ascii?Q?JUTjF+FlM85e6dJ29xka1DWSGXSTCVtTMHJoFcbTYp0FUrNfeUtQb3M0S7aO?=
 =?us-ascii?Q?kc8x21838uDKnQ0+v/OdYXd04iuLkaGFCHOuXUkZom62/xHNuise6kjR2Lbj?=
 =?us-ascii?Q?dBqnzETxsCYNXTwX/DS0yWROhXunbkvBVAFDKhDDShoY668=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qULacRz2eA2JYYaPklS500cKFtuSNtcFwDbAd/rSa21wT9djEif+02vNPFfR?=
 =?us-ascii?Q?0RFf5u2pnLmBfkveS5Gcd6qHF/Gvfa1Rm6P112PeDE8Tp0Yo7/SS6agj5Glx?=
 =?us-ascii?Q?BP0kKunMiFIJ01rMTFNLWJTupTNhY19kMi1IjP78LTB++t4XqFz1mcUemgsS?=
 =?us-ascii?Q?63jwCl2/ExUbjRC+2D4Asd7YptYkMPs30EoXsL7NZ00u+Ucpu0YSjnz0Jm9+?=
 =?us-ascii?Q?T162hqY+8U+tyCmSAL9j/qRkhPExvqXBkpFOoCQd7mVMZdwLNKFCWHdRlMbe?=
 =?us-ascii?Q?OOxvAtfCURZ18hyosxgTYyiNwgMEVPO5Ucc+IKTY/yJ+FBm/sfo0M5YQJm0S?=
 =?us-ascii?Q?kYRcBfeZ5juuD+lOjs/LnRt2xRZ649uYPdpj0Z5jLQjkegv0X+j8JIpPgLqF?=
 =?us-ascii?Q?fQz+82JsFpEdO/lsDUCRJRsEFPUBikEaxe7zUXpu1aBqBozsTZVSKz2ZrsZo?=
 =?us-ascii?Q?7aMvgQz8AiHmnm6TOlkFrbZM4G7gah5u2oASQr2Gj2vhyWhN84j/nrhEzpjp?=
 =?us-ascii?Q?ijiKmZoLR0T7lkWcPFuWiCJObZkMpIC+g6ceSthJ57bwzarQZN+yLF0cU9zw?=
 =?us-ascii?Q?+CHAWQ33mvFos4AA9shT6Eme9FQvx0kk7LLqgeLmS02s/w9qQ8sDXa10XYrX?=
 =?us-ascii?Q?AkPKnNqpesR2AEKnAq3BTsVwk/S11n26JgorhHgbQu9SGa5bDvVD8FG6J7Pz?=
 =?us-ascii?Q?q/DWrjxzp10IBw4jOizcXSJByGTIRpsKLOEzYndfD24u7fKrORD8F6x9LtXc?=
 =?us-ascii?Q?VEsaw+uA5mAZRR9RGj7BZpe74TqohKoTA96xDzQqLyt6MRHbCmvPzP82FBrC?=
 =?us-ascii?Q?fi4XlS7jT9qu2MynwdV0PhaeBcoo66EnCJfPe5u8uw7Xo09zWTeyxu4ka9vu?=
 =?us-ascii?Q?HKdVEIugNxBBRyUaBvZ8FdTaL4zoiQjtZHYjR7zE8jbxaxzXiF/7tvXB/s06?=
 =?us-ascii?Q?33Cr/fUALSnYQH75ri5ObzBE5yFe1jDf8SR5h2srRbXOIeILf1e9K0jknqYS?=
 =?us-ascii?Q?vxfJ6d4TzVCjKiieZc4brrkGwqXZ323sW9FEltG9tNhgIwDef3z0hfrvp+4V?=
 =?us-ascii?Q?3gPcpz66qZvafo5SWgkzr9n/C+8D4uz5VZ3lbuI7RHm0/q79PJ7BnmgHo1n6?=
 =?us-ascii?Q?tLnDXKkZNCB9ZzW7U0LY9cnxOTYvwD9SH4f5R1RhmcNLNZUYzmFpxzmCBkWn?=
 =?us-ascii?Q?fh2L6bpLuCeeAfTKhrkpl0gahktyX9Q/B4XKSkGMiWE4pOk+zbFm1afV1Svw?=
 =?us-ascii?Q?PaGiOuz2M8oT/88tYvfikQWlHt11ZBwYEmqyI0WIhbhXKYwFFcMsx1CVTBUh?=
 =?us-ascii?Q?4AVRwJGsGL9nRAG0+Mp98NqWPa3YQGdQHEODgKCdDq1W9AmQhkT7rtnFOgPZ?=
 =?us-ascii?Q?urKor8BofLLiHMVWApW2BOzT4oix0RmiQAhH24R7+pRTZLYNcPIJ6jvPzaga?=
 =?us-ascii?Q?CYUFAQZRxSU=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8deaaf7d-2820-4b50-68ab-08df54debe43
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB15777.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:52:56.3283 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18594
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When SPL is loaded over USB Maskrom (0x0472), the RK3308 BootROM jumps
to the downloaded payload from inside its DWC2 USB OTG interrupt handler
(GIC_SPI 66, INTID 98 / 0x62) without writing GICC_EOIR.

As a result, INTID 98 remains active in GICD_ISACTIVER3 and CPU0 keeps
an elevated active priority in the GIC-400 CPU interface. Rockchip's
proprietary Boot1 explicitly writes 0x62 to GICC_EOIR and disables
GICD_ICENABLER0..3 before handing off to BL31, whereas mainline U-Boot
SPL does not. Because BL31 does not clear active SPIs or active
priorities, Linux subsequently hangs during secondary CPU bring-up
(IPI), TSADC, and FIQ debugger initialization.

Add a weak spl_soc_prepare_for_boot() hook called from Rockchip's
spl_board_prepare_for_boot(), and implement it on RK3308 to retire
INTID 98 and clear GIC-400 distributor and CPU interface active state
when INTID 98 is still active on SPL exit. Cold boots from eMMC/SD/SPI
leave INTID 98 inactive and return immediately without touching the GIC.

Tested on an RK3308B board booting mainline U-Boot SPL over USB Maskrom
(0x0472) into BL31 and Linux 6.12: all 4 CPU cores, TSADC, and
fiq-debugger initialize and operate normally.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
---
 arch/arm/mach-rockchip/rk3308/rk3308.c | 39 ++++++++++++++++++++++++++
 arch/arm/mach-rockchip/spl.c           |  6 ++++
 2 files changed, 45 insertions(+)

diff --git a/arch/arm/mach-rockchip/rk3308/rk3308.c b/arch/arm/mach-rockchip/rk3308/rk3308.c
index ac2aa2f5..688c719d 100644
--- a/arch/arm/mach-rockchip/rk3308/rk3308.c
+++ b/arch/arm/mach-rockchip/rk3308/rk3308.c
@@ -4,6 +4,7 @@
  */
 #include <init.h>
 #include <asm/armv8/mmu.h>
+#include <asm/gic.h>
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/cru_rk3308.h>
 #include <asm/arch-rockchip/grf_rk3308.h>
@@ -36,6 +37,10 @@ struct mm_region *mem_map = rk3308_mem_map;
 #define GRF_BASE	0xff000000
 #define SGRF_BASE	0xff2b0000
 #define CRU_BASE	0xff500000
+#define GICD_BASE	0xff581000
+#define GICC_BASE	0xff582000
+#define GICC_CTLR_EOIMODES	BIT(9)
+#define RK3308_USB_OTG_INTID	98	/* GIC_SPI 66 + 32 */
 
 enum {
 	GPIO4D3_SHIFT           = 6,
@@ -155,6 +160,40 @@ int arch_cpu_init(void)
 
 	return 0;
 }
+
+void spl_soc_prepare_for_boot(void)
+{
+	void __iomem *gicd = (void *)GICD_BASE;
+	void __iomem *gicc = (void *)GICC_BASE;
+	u32 reg = GICD_ISACTIVERn + (RK3308_USB_OTG_INTID / 32) * 4;
+	u32 bit = BIT(RK3308_USB_OTG_INTID % 32);
+	u32 lines, i;
+
+	if (!IS_ENABLED(CONFIG_SPL_BUILD))
+		return;
+
+	/*
+	 * On USB Maskrom (0x0472) boot, the RK3308 BootROM jumps to SPL from
+	 * inside its DWC2 USB IRQ handler (INTID 98) without issuing GICC_EOIR.
+	 * Retire the active IRQ and clear GIC-400 state before entering BL31.
+	 */
+	if (!(readl(gicd + reg) & bit))
+		return;
+
+	writel(RK3308_USB_OTG_INTID, gicc + GICC_EOIR);
+	if (readl(gicc + GICC_CTLR) & GICC_CTLR_EOIMODES)
+		writel(RK3308_USB_OTG_INTID, gicc + GICC_DIR);
+
+	lines = (readl(gicd + GICD_TYPER) & 0x1f) + 1;
+	for (i = 0; i < lines; i++) {
+		writel(0xffffffff, gicd + GICD_ICENABLERn + i * 4);
+		writel(0xffffffff, gicd + GICD_ICPENDRn + i * 4);
+		writel(0xffffffff, gicd + GICD_ICACTIVERn + i * 4);
+	}
+
+	writel(0, gicc + GICC_APRn);
+	writel(0, gicc + GICC_NSAPRn);
+}
 #endif
 
 #define RK3308_GRF_CHIP_ID	0xFF000800
diff --git a/arch/arm/mach-rockchip/spl.c b/arch/arm/mach-rockchip/spl.c
index e989c148..9bb24371 100644
--- a/arch/arm/mach-rockchip/spl.c
+++ b/arch/arm/mach-rockchip/spl.c
@@ -145,8 +145,14 @@ void board_init_f(ulong dummy)
 	preloader_console_init();
 }
 
+__weak void spl_soc_prepare_for_boot(void)
+{
+}
+
 void spl_board_prepare_for_boot(void)
 {
+	spl_soc_prepare_for_boot();
+
 	if (!IS_ENABLED(CONFIG_ARM64) || CONFIG_IS_ENABLED(SYS_DCACHE_OFF))
 		return;
 
-- 
2.56.1

