Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B0A606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EUw3YBdi;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=XfdNDQMz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 83C3180B7F;
	Wed, 30 Dec 2026 13:48:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iw2qSf2EML_s; Wed, 30 Dec 2026 13:48:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 270AD80BCD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638528;
	b=UNSc97cWKa19ZK6tkAfsUcsnomSX8IyAq4QbM99heQjxAkAu24kbDm9WFxKszQynAErk
	 Pxs2eCYuaDqpy81gnC/7uFnvvtTmquMVkiEsFklPQYBqqkq/e6RxQfUEoJfOekDavaSYr
	 3oozKD7Hay5W7S8ogjDvSozLbCi/GXTyv8b8SbdCjjrwVMcF8roS5kd7pSmfEsMLj3Bi3
	 EbvyAFRsODapBaxo/KgbOxbOlxvEpzeW8c6YE1gDYoA8i3n5+dhVPsS1VLheyahI9lMNf
	 I32pXxKRIFESQGvYqUtr36ji2kpdXvy28cIyuOvhGjtUnklBhzhFXJRCoQtybW3/PSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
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
	bh=z5Gp1cX/X7YX4EwlNCayRAdrrAFZn0ASw63Gx/GCpqk=;
	b=pv1IShKoQBARo/+oPOAAZHiinP+5tke+gquQm1gPi/JGHfJaxQdxUXOK44FwhXl8JPA8
	 tP6faZ8IxHA7VoqiD1oc9bz34DLpo7hOePFy4U65CroX1HeEgd2QkltC7F/gDo/A8j55c
	 A6Zbp6NEDk1T80CGH6qWldHpvNF8tL/4Tg4b3ZpPgAmbP+X65Uf6T2ockqujkjUJG+RsE
	 dPtgJbtPEJeGnYV3TZ68m3wWz4a8vH5y03Qo09qIUUJiLfPOsCPsaYUuqqbzMC7SYnHVs
	 DqkCWqfdE46HeLJh8Z5MpbdgryO+DlYmQSPkrAQdCNdjw081M+x8HFjaWotUm57/Y6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638528;
	bh=z5Gp1cX/X7YX4EwlNCayRAdrrAFZn0ASw63Gx/GCpqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EUw3YBdiiSlC66ArCwMi9SZAZ7z7R0aYR6rwNuJ7vQVZLgnE908b4wY+CGeEoTEaU
	 vrqCCuEuBNSuUcLCCBhHJYxuTbMGlKqt/KNCFT1EBM4+TO8ujoebDmpirLZLb5XLve
	 syPCJ/Gr+1sICf8Xnltx6btp1DqBP+ZXspOJ0y9iu2LmtbWZlGtGo0XaUSUFEC66pd
	 Fs059ZQQs8AU1c1ep/Zuo0DfnOO2+Lika0UtH6uB8VyjS87W6oKo1XcuI96NO48YPj
	 rzW6I4dOdFMfQRWIU3eyqmPkzSdX3mGhulEZtlT1kZ9xO2OCKMq8PJ24ZFUbgeNIAF
	 7VtVAsObqYhbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 270AD80BCD;
	Wed, 30 Dec 2026 13:48:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D7816D32
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D4C474015C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8nRWOJJPNweK for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 07:28:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7AC234009C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::2;
 helo=sj2pr03cu001.outbound.protection.outlook.com;
 envelope-from=tze.yee.ng@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=XfdNDQMz
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7AC234009C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z5Gp1cX/X7YX4EwlNCayRAdrrAFZn0ASw63Gx/GCpqk=;
 b=XfdNDQMzpZwdGG+GnchhHsmD7K6HyE+6GIgCczwfmSC8vi6BJZcNgTkyd7KrlL5Vtk1WWNmxTe/zZUxDHnhed1ggxb5b03fRrWVRvTYEOJwkYfI6SKWYrWbR8yGV3gHlPbSmxGmR50QqkzCzqLMJuFvt2lMx/SS9ft+Vh3jfz8yrXb0kt4lDgFuthc3IN1qCTEKjN8HwGsFijbfotU7jkD7qRqNnC9R8LEJDgG2aAesso6oMrfxoKOoVV/nurxYzWcysnw2LUgBP1ZAUbnd6/em/osOeeCEi2YrZzwV0IaMy8zd5JiylgBjINXtEKk9LWTT/vAQ8j1M/Adbm4ZlKjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by LV4PPF1E80D5755.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 07:28:31 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:28:30 +0000
From: tze.yee.ng@altera.com
To: u-boot@lists.denx.de
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 u-boot@lists.u-boot-project.org, chen.huei.lok@altera.com,
 alif.zakuan.yuslaimi@altera.com, boon.khai.ng@altera.com,
 kok.kiang.hea@altera.com
Subject: [PATCH v3 3/4] mmc: sdhci-cadence6: configure PHY control register
 per speed mode
Date: Wed, 30 Dec 2026 15:28:09 +0800
Message-Id: <20261230072810.2360280-4-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261230072810.2360280-1-tze.yee.ng@altera.com>
References: <20261111085056.15418-1-tze.yee.ng@altera.com>
 <20261230072810.2360280-1-tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0078.namprd03.prod.outlook.com
 (2603:10b6:303:b6::23) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|LV4PPF1E80D5755:EE_
X-MS-Office365-Filtering-Correlation-Id: b08b619e-7706-490e-5118-08df664680b7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|11063799006|56012099006|4143699003|6133799003|3023799007|22082099003|18002099003|55112099003|261026121527099003|261021123027099003|261009223027099003|261022075727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: yl0euwaUv8N8WBcSb5/OEKG+ErDGKEeQgYVUr1Gc3JNwzrJxjdbvFmPyPkwqQJe4nH0vqWtnnyteIA5WakFLSmlOK56JQlpArYK71+ihnm0KLL0BruJ1L0fXRjngV12s/2ZWyY29zEXmGKRQI43w4rOobAgf5XTkI2cmBZA9r5JrCK9u9eAfDH+f5e3aWiB4SVeJ7j1TJtDv4DM0Wkb9ZBzXXx0J8RlcCjm53jBwJrqfJZtkq8E224FXmEMzm8lNU8apU5o5hoYBqWDiSQKypal5rbXAKUv6Uwu8paL7mG0yH0Vm5vCw07cjPQYgnr5rOauQYdC9NROXiTLAWIok61cZpe564X8iNZUzQLQJo/VIu2elSSiLFtbjYYH7882RssoF4cPuapKAiQZrCuDjKzSPAALbMUdzIs8Ff2KL8L5SDQCD8DF8PJss2qZutwyFKB0B7liyN4JmEWddjhrkrwUZm02sPu/vnx4jMx5+I35lIzs+z4NOKTOUpYSZSPpxn1oBAmlQtSVPglNe06NG6zDIbqD1pRWGj/pJzLSAnDJ5W1SSs/UHPvuVIKiWURsz/T3v1HiokfHRWyhCDX7WjXPzuJJvIGFLWhiAed822+uRhC3YODHdQWdhCRmrsrEDFLV4l0VPaU7VSUo+oIVTUwIwCCBWuf0NOtixxSh7f1k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB5950.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(55112099003)(261026121527099003)(261021123027099003)(261009223027099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9ZJKf2HuF5w7yzkq5kv1zN/VieECm29sctl76tV9J6Lk0mF8jV1Auxcs7NIa?=
 =?us-ascii?Q?/mxPz55qs1NTHB+a3hAIpjo0Cgqdxd98mlnaScjsQ3jOFq+q22HtTddKz7bG?=
 =?us-ascii?Q?XLeoRuND3E4CxXrquTWSWfCX8FWjHk7n/fDIkgl2i/pRUJiNRhEJM/fXG9fX?=
 =?us-ascii?Q?tbWZR54XaST+r/rt5qEYSLp0ETQAQY5D5ZJGfFeyDjCuf+IwVe1sUAjUr1Mx?=
 =?us-ascii?Q?ucApL39Hs5yK9SznTbsm12NTUUH08hd92ZM8cSovhEYhx/mc9zJuMBX0D5hK?=
 =?us-ascii?Q?uUxEzhwur5/FLtZkC+C53UUtPyFRO7N0MEDhaPgjF/vKI6XEM0nWl9sBMblD?=
 =?us-ascii?Q?tShoJIVyVMcBcgKUjpRViIyQodOh3Spn9ivg6sP8gedATIES+rFwHYTcmJ4c?=
 =?us-ascii?Q?DZqiEWO0CMWVTAvqEW1BFj7yvExZfQ2SHKmQwzmUDyDNKqOMPj0SkBZfSpqZ?=
 =?us-ascii?Q?5tExWuOdFLVc+DMsNA74nKdAQFDaaHaOVp25QE/IoUVMSTiBMvVvGKPDFWtR?=
 =?us-ascii?Q?zTSHyPlm4Qd7ijteTE//p/S/umxE8i4AzvrIFkjxiaMNoRkKmquz/HWYhujs?=
 =?us-ascii?Q?3v4zpXAaFdHDURzJwPBDQAG0yXC+VPx5tWXvavcNDfk+Z/A/mkvDLlYcJRdm?=
 =?us-ascii?Q?/rRFGIC2MbhvN7iGsT1wdfQjq4Sz8ukzPrEZIc++vd+PFdN6d1T5edFPjr7s?=
 =?us-ascii?Q?mJWUeqTfinWC5ZUsZaQUJa5+nsHukMKTRmQJnB1ZRACJZbbLf3nnfIkZTnec?=
 =?us-ascii?Q?FAN/iz9hjWAMi0kFqWaVwGdD/XXxUdx0nXU+kabLrA0gut/YIpPE/vqqoVVZ?=
 =?us-ascii?Q?mQjNAoTY2S6Ag1T2rJGns2PJpFA15xU110MtfSE/oTWpIfTa42StCMWRHGgj?=
 =?us-ascii?Q?o1SHLtwtyGziMN+z2dglViGB7utzEpCs22B2YF7Ppzw6xY+o1h/UpywXPKf1?=
 =?us-ascii?Q?n/W6dKgn6wbuGiql7O1wMV5IWY5sQzWLeCj1pK4slRpTKyTwLZnw+E8c1DLq?=
 =?us-ascii?Q?jTtkuMllg6/oTeDdQKHBHXaTZaCQz4QFeE3jzP458luvCGx1hPYzT6dSdHFx?=
 =?us-ascii?Q?ybwCTWcRxUQanWPKYr4ykD8+RFVSx8Vs6bqBcmeIGYh0YC2IAeMwHgkJKv7q?=
 =?us-ascii?Q?d2amv0DM0+G5s3c0q1ajt9IbvMuTQWF7buAn1yqZvJkX6sV5T19r1vHpN3VJ?=
 =?us-ascii?Q?lzu/9uNnku75evUyVoFkHzyjDwU8jpq8/l21I3s7EuxlW1D5S768u8/O49qW?=
 =?us-ascii?Q?CoqxaKAB8DdWxQmuQKf7MkPQEESSU0gxV/zGJtpeW2Qgq42alLP1tONEaSJ1?=
 =?us-ascii?Q?gwN4ki90iJnyMNmA5ykbaqsiopKD7G96j2vRu0CFp41HEpOdDUU/gwFCUP/s?=
 =?us-ascii?Q?Zq2N3z0a5jun4prCRIgwWnvEeoA0LwSNzb1uLpDHDqwDCst1FZ+m6w+yDIpO?=
 =?us-ascii?Q?BSdpxkxyOXzZEAbd87q7tXgt+1RfOEwdzysJWOIJS/PwQpJ3V53rCG4KfGC8?=
 =?us-ascii?Q?FJjwxAMLOYaYcpXzt9EDUffgVEsFohGTheLKtveSMNoZd9ejlF3VmZ6BwyMf?=
 =?us-ascii?Q?7Ub0MzAD4eu33e082GwN1/WVeB9LzWJW297LNzvylxiKDe6L8wdu61y9yncg?=
 =?us-ascii?Q?SjNOHjkwBtHqzRI7KYHDBRmd+80MI52AOxfLyFxQnWNdBE01+NEnfMTiYyia?=
 =?us-ascii?Q?r/21BBoH9+IxJWOYtSPC0Al0pTYYCvxdA56SEYItHxWy8WWCbY6y6jDJ/wWa?=
 =?us-ascii?Q?Jo8bXlhmOQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b08b619e-7706-490e-5118-08df664680b7
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 07:28:30.7900 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FEenxj0hZoWQ3gOiRz0U29v+2EqUcKNg3+1dopm8OsAHMXdeYbkcnaU3YhCxyDLm2skyaoyzXbhHj3Wp6N30tQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PPF1E80D5755
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:31 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tze Yee Ng <tze.yee.ng@altera.com>

The PHY control register (0x2080) holds phony_dqs_timing (bits [9:4]),
which positions the fabricated (phony) read-capture strobe relative to
the data slices. In the extended-read modes the phony strobe is one
half-SDCLK period wide, so its width in sdmclk cycles is half the
SDCLK/sdmclk divider and the field holds that width minus one; it is 0
when extended read is disabled.

Add a "cdns,phy-ctrl-*" entry (base 0x4000) to the per-mode PHY
configuration arrays and program register 0x2080 on every PHY
adjustment, deriving phony_dqs_timing from the current SDCLK/sdmclk
divider instead of carrying a fixed per-mode or per-board value. It is
ignored by the modes that select the loopback DQS read path.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v3:
- Derive phony_dqs_timing from the SDCLK/sdmclk divider (phony strobe is
  half an SDCLK wide, so width - 1), clamped to the field max, instead of
  a fixed rebar-pulse constant. This matches the derivation in the Linux
  sdhci-cadence6 driver so the two trees stay consistent for any SD6HC
  instance rather than assuming the Agilex5 clock.
- Only derive it when the card clock is known (plat->mmc.clock).
- Drop the "cdns,ddr-phony-dqs-timing" DT override; the value is now fully
  driver-derived.
- Reword the commit message for the new derivation.

Changes in v2:
- Derive phony_dqs_timing (PHY_CTRL[9:4]) from the per-mode extended-read
  setting and program it on every PHY adjustment, instead of writing a
  fixed per-mode PHY control default.
- Replace the raw per-mode "cdns,phy-ctrl-*" board override with a
  DDR read-path "cdns,ddr-phony-dqs-timing" override.
- Expand the commit message to document the derivation.

 drivers/mmc/sdhci-cadence6.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/mmc/sdhci-cadence6.c b/drivers/mmc/sdhci-cadence6.c
index 8f9d9ceca3d..1ea7a1abe39 100644
--- a/drivers/mmc/sdhci-cadence6.c
+++ b/drivers/mmc/sdhci-cadence6.c
@@ -58,6 +58,9 @@
 #define PHY_DLL_SLAVE_CTRL_REG_READ_DQS_CMD_DELAY	GENMASK(31, 24)
 #define PHY_DLL_SLAVE_CTRL_REG_READ_DQS_DELAY		GENMASK(7, 0)
 
+/* PHY control/status register */
+#define SDHCI_CDNS6_PHY_CTRL_REG	0x2080
+#define   SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING	GENMASK(9, 4)
 
 struct sdhci_cdns6_phy_cfg {
 	const char *property;
@@ -80,6 +83,7 @@ enum {
 	SDHCI_CDNS6_PHY_CFG_DLL_SLAVE_CTRL,
 	SDHCI_CDNS6_PHY_CFG_DQ_TIMING,
 	SDHCI_CDNS6_PHY_CFG_DLL_MASTER_CTRL,
+	SDHCI_CDNS6_PHY_CFG_CTRL,
 	SDHCI_CDNS6_PHY_CFG_NUM,
 };
 
@@ -102,6 +106,7 @@ static const struct sdhci_cdns6_phy_cfg sd_ds_phy_cfgs[] = {
 	{ "cdns,phy-dll-slave-ctrl-sd-ds", 0x00000000, },
 	{ "cdns,phy-dq-timing-delay-sd-ds", 0x00000001, },
 	{ "cdns,phy-dll-master-ctrl-sd-ds", 0x00800004, },
+	{ "cdns,phy-ctrl-sd-ds", 0x00004000, },
 };
 
 static const struct sdhci_cdns6_phy_cfg sd_hs_phy_cfgs[] = {
@@ -110,6 +115,7 @@ static const struct sdhci_cdns6_phy_cfg sd_hs_phy_cfgs[] = {
 	{ "cdns,phy-dll-slave-ctrl-sd-hs", 0x00000000, },
 	{ "cdns,phy-dq-timing-delay-sd-hs", 0x00000001, },
 	{ "cdns,phy-dll-master-ctrl-sd-hs", 0x00800004, },
+	{ "cdns,phy-ctrl-sd-hs", 0x00004000, },
 };
 
 static const struct sdhci_cdns6_phy_cfg emmc_sdr_phy_cfgs[] = {
@@ -118,6 +124,7 @@ static const struct sdhci_cdns6_phy_cfg emmc_sdr_phy_cfgs[] = {
 	{ "cdns,phy-dll-slave-ctrl-emmc-sdr", 0x00000000, },
 	{ "cdns,phy-dq-timing-delay-emmc-sdr", 0x00000001, },
 	{ "cdns,phy-dll-master-ctrl-emmc-sdr", 0x00800004, },
+	{ "cdns,phy-ctrl-emmc-sdr", 0x00004000, },
 };
 
 static const struct sdhci_cdns6_phy_cfg emmc_ddr_phy_cfgs[] = {
@@ -126,6 +133,7 @@ static const struct sdhci_cdns6_phy_cfg emmc_ddr_phy_cfgs[] = {
 	{ "cdns,phy-dll-slave-ctrl-emmc-ddr", 0x00000000, },
 	{ "cdns,phy-dq-timing-delay-emmc-ddr", 0x10000001, },
 	{ "cdns,phy-dll-master-ctrl-emmc-ddr", 0x00800004, },
+	{ "cdns,phy-ctrl-emmc-ddr", 0x00004000, },
 };
 
 static const struct sdhci_cdns6_phy_cfg emmc_hs200_phy_cfgs[] = {
@@ -134,6 +142,7 @@ static const struct sdhci_cdns6_phy_cfg emmc_hs200_phy_cfgs[] = {
 	{ "cdns,phy-dll-slave-ctrl-emmc-hs200", 0x00DADA00, },
 	{ "cdns,phy-dq-timing-delay-emmc-hs200", 0x00000001, },
 	{ "cdns,phy-dll-master-ctrl-emmc-hs200", 0x00000004, },
+	{ "cdns,phy-ctrl-emmc-hs200", 0x00004000, },
 };
 
 static const struct sdhci_cdns6_phy_cfg emmc_hs400_phy_cfgs[] = {
@@ -142,6 +151,7 @@ static const struct sdhci_cdns6_phy_cfg emmc_hs400_phy_cfgs[] = {
 	{ "cdns,phy-dll-slave-ctrl-emmc-hs400", 0x00DAD800, },
 	{ "cdns,phy-dq-timing-delay-emmc-hs400", 0x00000001, },
 	{ "cdns,phy-dll-master-ctrl-emmc-hs400", 0x00000004, },
+	{ "cdns,phy-ctrl-emmc-hs400", 0x00004000, },
 };
 
 static const struct sdhci_cdns6_ctrl_cfg sd_ds_ctrl_cfgs[] = {
@@ -299,6 +309,28 @@ int sdhci_cdns6_phy_adj(struct udevice *dev, struct sdhci_cdns_plat *plat, u32 m
 				  phy_cfgs[SDHCI_CDNS6_PHY_CFG_DLL_MASTER_CTRL].val);
 	sdhci_cdns6_write_phy_reg(plat, PHY_DLL_SLAVE_CTRL_REG_ADDR,
 				  phy_cfgs[SDHCI_CDNS6_PHY_CFG_DLL_SLAVE_CTRL].val);
+	/*
+	 * Derive PHONY_DQS_TIMING from the SDCLK/sdmclk divider: the phony
+	 * strobe is half an SDCLK wide (half the divider in sdmclk cycles),
+	 * minus one. A no-op under the loopback DQS read path.
+	 */
+	tmp = phy_cfgs[SDHCI_CDNS6_PHY_CFG_CTRL].val;
+	tmp &= ~SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING;
+	if ((ctrl_cfgs[SDHCI_CDNS6_CTRL_CFG_HRS09].val &
+	     SDHCI_CDNS_HRS09_EXTENDED_RD_MODE) && plat->mmc.clock) {
+		struct sdhci_host *host = dev_get_priv(dev);
+		u32 div = DIV_ROUND_UP(host->max_clk, plat->mmc.clock);
+		u32 rebar, phony;
+
+		/* the controller programs an even SDCLK divider */
+		if (div > 1 && (div & 1))
+			div++;
+		rebar = div / 2;
+		phony = rebar ? min_t(u32, rebar - 1,
+				      FIELD_MAX(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING)) : 0;
+		tmp |= FIELD_PREP(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING, phony);
+	}
+	sdhci_cdns6_write_phy_reg(plat, SDHCI_CDNS6_PHY_CTRL_REG, tmp);
 
 	/* Switch Off the DLL Reset */
 	ret = sdhci_cdns6_reset_phy_dll(plat, false);
-- 
2.47.3

