Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBEC606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y16rlQwp;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=nQJJ6Nez
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6584940723;
	Tue,  8 Dec 2026 04:36:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZtIvawmr_rXR; Tue,  8 Dec 2026 04:36:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A1562406D8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704561;
	b=pzJ5fnyLRfofQaGEYcwHBlfXuNA8Mua3yrAuk0EwWATzskr2OjTAw3cCps3czOgmvUoS
	 1SYKxo+Uvk0MJ2Cngi2mRYmMW/qU8O8aCgNxNuWymL+owwzbRJscVE/rBHJOCiIcOSi1f
	 2UCFu4AJjm6+fy7dyjy7/C8jXAX6Uq2OIH/wqt+jkkDlgPWBoTfnJK8nxUNJo8SDmIPfS
	 JDV0LTQzdyahjIad+LlcLlCX37LPRxyWvfJ4qWyOOp3JbTWGIkHDh98AgyNvJYyotEBvl
	 FTcEhTeyq7LUC6ShQWBcS2uWp1ybL3WUEGnC/E5y1nG0E9AXqu9ai3JI+BGfBxLfo2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704561;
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
	bh=ofBItEw87N/swZpVs6EF1SPp0TxNHFJHHNy4ToV2q6c=;
	b=LHfEdCXIapUAeuMOKIzi06JVrfIs+sUDQIQc4RrmdcNijDbgjDsSbX/IUdrDqWSmDU9/
	 J0wUVhFkQvFx94z8tt/DO/Qs+u0aQD/+GdB3rO8ZuUc/ITb1dVMjYH3C8cHw+TK5hziML
	 oPHWfyfnEuEeVQgV+7W3+TK34kOiaXFWKR+0WEjFAAx/CQjQZESCQ9rDg4sHD7B0p97Df
	 2JVv2FPR76dtl4cWzvLixxRgLyWMqa5rESoHSQOgIA8WC+7wkNbt/HAP/I+G2qDFnZBD0
	 7YUugG8DNi0Y5QrobDzawzLTKo2oEOX+M/z4GaaAaYitV62l1ng1cldSDJU4F8O3sGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704561;
	bh=ofBItEw87N/swZpVs6EF1SPp0TxNHFJHHNy4ToV2q6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y16rlQwptw3qgFShpoOtTTy4AIA/VCpnhM/2VMjWjc/lvcpys39xBlnSjbWbTuE3q
	 I1H0BLh4j0fCRHwG6dIckCmDJ9YcCgv6Rc7MK6MgTatjIGwNlBsE+i3MnpMS+z35OR
	 gAov5f1RjwizzyIDEyMIuCJAZfmzmiAkGjnTObBpqF++V1FU80GNlK2zLJ/M3rgz6I
	 KAEdyicPZzL9idUlP+I3kaCTXY16qkGP2JEYwb8OyjNFcTIk6KdP/YQeGP6apZSC/Q
	 0lWlttm/SXhcwLANjzxXjfUnLL/3wRJhtIA5gIOUWlb3reM5ZwqI7BP4XmjfBXNgvw
	 Z/KjlZndmqyOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1562406D8;
	Tue,  8 Dec 2026 04:36:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7697649E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5CA0E60762
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_3oSSO9hvIo for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 03:52:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 84AC560600
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d406::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d406::;
 helo=os0p286cu011.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=nQJJ6Nez
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d406::])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 84AC560600
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ofBItEw87N/swZpVs6EF1SPp0TxNHFJHHNy4ToV2q6c=;
 b=nQJJ6NezwuQupjEXFFNiUzvFNjAM/vj/x6Xx7RCdgALAmoneXkp/VFCaLaGWdoTt1sNLAcHteNki1VQx8IyRm4W+aDjLEejqZs3JSM9q0+FwiOu7q9tDxUpJwUOccUa2h3PKl9aKkY2h1zHhCXy1G1SYaf32jQxIhDWiT07phd3HwYCj5A+JTi3q4Oax9RtElAn4jmMQ5e+8Rd2dHDZfCfiI8jJ5hkkIVsiIvN1ixNQ1KZDcWq7MbF/2b164ejJRuSoMVI+wRZqfnYb+uu3UjdBea6QfgPIn/IFRG5sGYZQeuqpq0F6TQKGWQZ8TgHhqPpSeS3QzURBupDPXHmspIA==
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com (2603:1096:405:2bb::8)
 by TY5PR01MB18594.jpnprd01.prod.outlook.com (2603:1096:405:3e4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:52:52 +0000
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39]) by TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:52:52 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH 3/4] rockchip: rk3308: Configure WDT and TSADC to trigger
 first global reset
Date: Tue,  8 Dec 2026 03:52:19 +0000
Message-ID: <TY4PR01MB157779A6D553D0098407334D7C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0003.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::16) To TY4PR01MB15777.jpnprd01.prod.outlook.com
 (2603:1096:405:2bb::8)
X-Microsoft-Original-Message-ID: <20261208035220.476628-4-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY4PR01MB15777:EE_|TY5PR01MB18594:EE_
X-MS-Office365-Filtering-Correlation-Id: f0d8fca3-c47f-4745-e743-08df54debb94
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|37011999003|24021099003|15080799012|19110799012|8060799015|260925184616899003|25010399006|5072599009|41001999006|21061999006|51005399006|40105399003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?LWgvfCMJt8NB7thTS0pt0scofB9APtpDW4lJhygoopmYwd9qEl34SKa6SsPN?=
 =?us-ascii?Q?qMUaNEP9NpkKmz3Fgqd6PDUXKvL2HOdDRLw5BSAEdPbZl4GAvrjaizsDDCsW?=
 =?us-ascii?Q?VeVB/5Y4c+mCBEqsMpVAvDRO3T/ssPPzFuy6he8ZBKpGyHB8ni1egRZDO7ag?=
 =?us-ascii?Q?UPO1eK/P+f+qJ5YMutxFtEMqg3XrenGwDB68lIN3HMzjdY1r94JvsxO/JbUb?=
 =?us-ascii?Q?Zs0BLSXLQImZ2/PkX235Y67RN6LwKYkIMl7Gi5qtCFgx75NtQGxsxjCImY4S?=
 =?us-ascii?Q?nv/ADt46gsTmo3qkuWW3iQfGBuBDZGJfvw2O4n6bM8H2HUXMo4bW4RWlujq0?=
 =?us-ascii?Q?vEs2+1/4/xsW/aNaO2G/AKi/SGn81HIG/6c1undOJq2JW6HMWCrmtJ2iuTMp?=
 =?us-ascii?Q?rh1rh2q4EbXuk77gebXORskEE9N8IOszZFZu/n2XkJXccYhKkbBE1E7fkAuG?=
 =?us-ascii?Q?LNWoF2Y0p1Egg1Mil2YjiHsXdfnD4l7xQNSbfC0SMAwqnzgqIYL4YciEEmlg?=
 =?us-ascii?Q?CS04MHcCfzjzc1xjCX6JHXGBjZxauTHeHRwBcxEz+8xtQqdJRgzkHkpXUNb7?=
 =?us-ascii?Q?/53YNAA0atfcd7iykh35VwhNaEI8qqQfs3N7CWkmExaHd0HKhR/uEZ05X/yQ?=
 =?us-ascii?Q?rIfP1pRKeWu9uUnzj79CxRR2wf+5AEnEuVHOE5B1+Ef5worn39fylvVyDcbD?=
 =?us-ascii?Q?s2e0wuMNVQTEVrCGaK0u6NZKlHx4gatCac/EXs4QuXAPVBMFzon2RbAl7Fd1?=
 =?us-ascii?Q?fjjMdct3PgwPEpv9+H2VwJAGz6C4suAibjJcXTQuiZQ5etCxM+sCLXVJi5dL?=
 =?us-ascii?Q?2rQ1nQ34A2Pf5VUA5i7cLgaIUJsBWEp02w3xYdWZOy2xf9E9ytdPpSWTEdne?=
 =?us-ascii?Q?Ka06WFVQvEaT4A8cu5Pbqzfn8H6JBu25pBJ/sZ9MuxZtEUisEoOpFeoxRzzq?=
 =?us-ascii?Q?XMUU2DotQ94BkmzQnu29Cs8C7Q4cdvQ8maV5NkxCNDihVLkoW/je4142GnWW?=
 =?us-ascii?Q?VTICarnJ1s+0ZE0wyypqekAGmKOqFZhzopk8CF36fhZv/uJGHxz7S3/VF1D8?=
 =?us-ascii?Q?1NlHWKlD?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ms0gjw3MXR96GbzM66RUWJ5fIIKHKSVajbedcoX5NcTxqb8CL2pxvKmGGvy8?=
 =?us-ascii?Q?Uia8as6SSYQkKRZd2wX3OF3TjZ4PgF6EVqJmHORppmsehB2m8S8LC3wGNEej?=
 =?us-ascii?Q?mWJz7scwTtav9QI6Wg5k72k9kAVxVC+1Jpjrqk+YVVwp03HXHaLOrM4LXl4e?=
 =?us-ascii?Q?1Jsro17U0qHuLbJRT74eBtuTaG7zH4Mcq45Qf+BjO/V4b9CPoQuHkO2H64+E?=
 =?us-ascii?Q?HEQeo42BAcuiIOmKyMq73iqvps8H70KcZEVNOU4kgSw00aahKRyoXLKWM68y?=
 =?us-ascii?Q?Cfk4x+T8Ib7tfhgZKVCIv9dv9Wt8ly6Ti0Xz5AarWpwoXV75Ar9blyxfh5C9?=
 =?us-ascii?Q?K0VKmf45cDKrG4jqy17IGb5ilT2kcq+DOgVO85WQ9YRtcTaRQHU+zTXoxisD?=
 =?us-ascii?Q?WTMskFrA21dibyeYvi52vv+SUupaO/65wJaRm85rYi3Gs4YbQ2qvUPja96HU?=
 =?us-ascii?Q?RZGaKOvg4BOpDV7+8ThwKxVDdcWUPH65ezYjwTInIRRZZ3fvx6IASlgfmGnn?=
 =?us-ascii?Q?e54YO4LX65tCpcGP69pZR8JTiOZZF7gmj9ZKurXXJtufMFlPpclNF8bfecQa?=
 =?us-ascii?Q?g/z5kr3NgfaSwoqcrflfQdxaYTW3NZkqIRNCqhIH4HA5wLK7jOGf/I8TAsGd?=
 =?us-ascii?Q?nMaPggKGXf07lFthTCCJj4TMNXUaM63QAtkQ+nQM9AfAkt3tWpEqfrANub3+?=
 =?us-ascii?Q?/n2aGBhdgw3JaIzUU5QNPSXnCN77URBzgu74mw7L8sDu4JaY3Bw77g0GZBwb?=
 =?us-ascii?Q?W+aapY79JxO4Os/pmx8P8OxWg1vmyh3geY8XA5e0u3R43z8F/vDX3wU0UiaJ?=
 =?us-ascii?Q?QvtNZFeyusLLX9j9sEbMxWlBLdf1k0HsK4Fwq+TW2fU6x21sEVm05fVE7Q+P?=
 =?us-ascii?Q?6q4w0K3Kh4gYWbsDniNiyyfjvKFkjCTRM7l/9l4T51iXxKOuURuCdgBrBYlE?=
 =?us-ascii?Q?8Qu31lK0MEUxFRRP2dO9iJjHsI2bzC44m5ZWDew+382LDAyiUpJ52ACtXlP1?=
 =?us-ascii?Q?9Qekp6Zcwoc/8ibCx8Dbfx7Rf4IfTHYgshepQh6BRnO9yyyIK5EkxhwEPuz0?=
 =?us-ascii?Q?X/KOWgQXs+cF12u2f1+nyxGtgwP8efb19W+mLRuMyhfo0rS6ewxDnmEJJ1OP?=
 =?us-ascii?Q?3s+wp/hPxdtmjFNlV8mtlx2dTsvVpDJQlB8haYms8UTcsu9pUezMK/P09xau?=
 =?us-ascii?Q?CTF8H9YwU4MfzgKPsnRWe7PDc5qxg/Tq4NHNGU97Fh0HQx79FIXc4FF7T8jF?=
 =?us-ascii?Q?uQH9yIml/OuMJVl7xSPUtLeZyBvQ+xb0h5+pNXeEscOEdOIV0z7YEzQM2CLs?=
 =?us-ascii?Q?/YlzTt9hnkYGLt1h9nSAnwI5Okka3S1JkWbY0pXgDI40gIxn3fH6SDhlVAX3?=
 =?us-ascii?Q?D6XK/tL8jUr21gka4ipCJEpDEx956y3IJOeBPemvKXrhuSdfaEO8lZsY6/8D?=
 =?us-ascii?Q?RbMWmeoeC0c=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0d8fca3-c47f-4745-e743-08df54debb94
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB15777.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:52:52.1472 (UTC)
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

Set bits [1:0] of CRU_GLB_RST_CON (TSADC_GLB_SRST_CTRL and
WDT_GLB_SRST_CTRL) in arch_cpu_init() so both the watchdog and thermal
shutdown trigger a first global reset, matching PX30 and the Rockchip
RK3308 vendor initialization.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
---
 arch/arm/mach-rockchip/rk3308/rk3308.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/mach-rockchip/rk3308/rk3308.c b/arch/arm/mach-rockchip/rk3308/rk3308.c
index 6916f1a2..ac2aa2f5 100644
--- a/arch/arm/mach-rockchip/rk3308/rk3308.c
+++ b/arch/arm/mach-rockchip/rk3308/rk3308.c
@@ -5,8 +5,10 @@
 #include <init.h>
 #include <asm/armv8/mmu.h>
 #include <asm/arch-rockchip/bootrom.h>
+#include <asm/arch-rockchip/cru_rk3308.h>
 #include <asm/arch-rockchip/grf_rk3308.h>
 #include <asm/arch-rockchip/hardware.h>
+#include <asm/io.h>
 #include <linux/bitops.h>
 
 static struct mm_region rk3308_mem_map[] = {
@@ -33,6 +35,7 @@ struct mm_region *mem_map = rk3308_mem_map;
 
 #define GRF_BASE	0xff000000
 #define SGRF_BASE	0xff2b0000
+#define CRU_BASE	0xff500000
 
 enum {
 	GPIO4D3_SHIFT           = 6,
@@ -123,6 +126,7 @@ int arch_cpu_init(void)
 {
 	static struct rk3308_sgrf * const sgrf = (void *)SGRF_BASE;
 	static struct rk3308_grf * const grf = (void *)GRF_BASE;
+	static struct rk3308_cru * const cru = (void *)CRU_BASE;
 
 	/* Set CRYPTO SDMMC EMMC NAND SFC USB master bus to be secure access */
 	rk_clrreg(&sgrf->con_secure0, 0x2b83);
@@ -146,6 +150,9 @@ int arch_cpu_init(void)
 		     GPIO3B3_SEL_SRC_CTRL_SEL_PLUS << GPIO3B3_SEL_SRC_CTRL_SHIFT |
 		     GPIO3B2_SEL_SRC_CTRL_SEL_PLUS << GPIO3B2_SEL_SRC_CTRL_SHIFT);
 
+	/* Make TSADC and WDT trigger a first global reset */
+	clrsetbits_le32(&cru->glb_rst_con, 0x3, 0x3);
+
 	return 0;
 }
 #endif
-- 
2.56.1

