Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74540606A32C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SOoag6+V;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kk90PNm3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4925D60EF8;
	Thu, 17 Dec 2026 12:04:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B0rqFxb3kZXm; Thu, 17 Dec 2026 12:04:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FCA060EB8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797509072;
	b=o4jhPje/fBrOkdPgQ2r0VbdBRrwCuM1un75b3PDgvhZ8d69QIZSuohuSbGPxETVeH6LS
	 gsuQPjwshlpeZN2FTMWt9ziWq02UrnwdMIYLe5MlGn0SKdXN87MtEj8WKsDMhdKUJtBtG
	 0SWkX1MKCMxlY5JEG7KjHKoDQgE7rRizgaYtDdALxy+zv2njscqFLVb3yGTfzZjGdZ7WS
	 IcolJC6ItbnhKDdEbUURDoYDMfmXb4DqPYs5DefTCueNQmpVrkYZNwghcIcMQHK9Aclkz
	 9hC5EweJNseeoe4wmsIm8r08xPRUyFv5456du0tpgY/ec902UcVqaDE3jGvVtVdHucQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797509072;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7LE5iUjGQNEk9GASWLOSHQTW8rYLfSqmqh33HeRfYEE=;
	b=T6h4uzpt423eAMqMhtATinNbjDEbK4jwSiPzefZnbqt21Q4wtscuwyTDoguEJLlElBne
	 B0uXfy4A22y/QM17n8f8wETGVB3AA5V62zVd7vw/IM6XF4aMbY5aZ3+a1T7iOUORbF9s+
	 nqyTitcpC2e8wNRw4xuHdGICg+6q4aLt5qbYapOdAa5oJX2kXPNMZmNwKgksWLfwT7OWk
	 raGtjdWE2qHQsk5j8esU3SwCrrpEXxx+qYpLvMbXDINZAO/J5ebxe5Ui2ShamaDCDtgpH
	 IYV9MxNdXKUVxJTQ6cKtjHbbkAlWPCsh6BPn2s/RGYKizL99Pfzlk7msjkUYqvndY2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797509072;
	bh=7LE5iUjGQNEk9GASWLOSHQTW8rYLfSqmqh33HeRfYEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SOoag6+VasRrTzTIn5G+X8LwZhLIqiiQ2XfSLu2wNPnfKPXOpdGGFcCJzhCg8YLMi
	 Y7dJ8ydqnXDRr2fqDiE0z6evhaJGz9wYyANWTORA/8rW0YncXaNWVwBo+VUcWHMCBn
	 jyFop6HENkrTQP5iVucQLbsEg8n5m1tSxnrsHs83UzOHkjSjj157IrX4SgBOgT7n7f
	 MaBqDDywaTlcKIo7C5LwUaqtcTCw45TtBSx9jpHwQzllwjjQFaxW3btBVtkNpxCmW3
	 9gYvEXUeioPRSw3dFkQU+FJNv0p2UDD3hTAtgrXn9C0lgXG6hTzeToq4QIJX7Jwkn3
	 WkGCJlM+n6P4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FCA060EB8;
	Thu, 17 Dec 2026 12:04:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B737D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:04:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F183640CB5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:04:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XvWnCNHqRSmg for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:04:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DE45F40C8E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d406::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d406::2;
 helo=os0p286cu010.outbound.protection.outlook.com;
 envelope-from=yangshiji66@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=kk90PNm3
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazolkn190110002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d406::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DE45F40C8E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7LE5iUjGQNEk9GASWLOSHQTW8rYLfSqmqh33HeRfYEE=;
 b=kk90PNm3/mHy3tLLXCM1h8VFs9q/stg0sQ7aON9nCx/At5Bcq0xj+BNBn+sFqP4Au9kNKHeN+pB+mkvqIfck0e2GdGPGpjE5t7w6QEyCdMvDNxjwkMxm57ZCPOSpc575D0EC/i81H2EIrCLzPSkVLVkbaS24I4IBYsoTfATnD4K4cN94Hf35O//yDB0Mm3aOcmVXHCG2QWKNszUrY6jVeSGi9N7XDsSYsAR50wO6aAP5Mk1dMtyt4R0+j5jzDILiRCUp3Pr1tHbxjOeH5akILhp/r+eE06msfNd4dF9nv42/qusWPQGlwXSUzhGfdjZsVpoiKZ40F8khHde17/sb1Q==
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14) by OS3PR01MB9850.jpnprd01.prod.outlook.com
 (2603:1096:604:1ed::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 12:04:25 +0000
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2]) by OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 12:04:24 +0000
From: Shiji Yang <yangshiji66@outlook.com>
To: trini@konsulko.com
Cc: suraj.hanumantkakade@amd.com, u-boot@lists.u-boot-project.org,
 Shiji Yang <yangshiji66@outlook.com>
Subject: Re: [PATCH] Makefile: tune LZMA compression parameters for smaller
 binary
Date: Thu, 17 Dec 2026 20:02:37 +0800
Message-ID: <OSCPR01MB1501918655B99FCDDCCBE129DBC5D2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216152504.GV3263933@bill-the-cat>
References: <20261216152504.GV3263933@bill-the-cat>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0022.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2b6::19) To OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14)
X-Microsoft-Original-Message-ID: <20261217120238.521366-1-yangshiji66@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSCPR01MB15019:EE_|OS3PR01MB9850:EE_
X-MS-Office365-Filtering-Correlation-Id: 14799ee5-99c5-4a49-940e-08df5c35e3e9
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|24021099003|8060799015|25010399006|51005399006|260925184616899003|15080799012|19110799012|10092599007|5072599009|22091999003|23021999003|24121999003|10035399007|40105399003|1602099012|440099028|4302099013|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?GjAWFCeABn0CAPKoFY+YL/I/gmKWwSu3coOKdYI4/b5TT53N0Ux7o2yl8Ln/?=
 =?us-ascii?Q?1RvpLk1/cdgorzwBykOIYYntPlEo3ZZtUHOWhSNO62w1XKh7BXyT+joVpRYm?=
 =?us-ascii?Q?I14dofMW2z4GGihWjGRJo7SZ2c3Igi6bBaBjek6W7fx0T+fjzomzJO61SCT3?=
 =?us-ascii?Q?weq28Tqoz9duPgEM2vS/NEqPspdcl6NhNwxJGzsVtspiBwUB1sjaKElBtmkv?=
 =?us-ascii?Q?sgmzV4aChbeomF5voaFiRBwpBgvq5WMfnSc1mvQHLJJvMM/3ICtnWqc0UyyB?=
 =?us-ascii?Q?kA1xFJw21kbnIxtSiZ54sjFsXAhqmAceDcuAL9R426yWZiWwOw8n3BDj2hnw?=
 =?us-ascii?Q?k6o65jdgPbKDCWLZScxjTTYLx9VmFFimxaTO4GWoZb12u93jpFMaBZiHlxsU?=
 =?us-ascii?Q?NTwJ8CK4T9UDmzopUVO9m93K6u1keicsXLpQoF0gIkt0VnnkY+olU9Q2Abt3?=
 =?us-ascii?Q?/1ZjGiQBpJMcapJECnDCAiZZLbO0t87zAkv4U7ybr2ziD4RgVxo2rHYj1q6y?=
 =?us-ascii?Q?K6+AuRdJpMD337cda7TMgVp9AdbM89zkExnD/qDKF7cq6UFf8KQJ2eIAJ0UW?=
 =?us-ascii?Q?BppdiiVQfE5O6MHzmpOEgGikF0z1Z9CKS7p9WUViu+kvV/ZeOjRqe6Ru6Q71?=
 =?us-ascii?Q?uQHiA0Z0HTsXXDfVuRr/LrsYMKepqvrmamSVfTSb7s/6bRCaOX8OIL3/YMmp?=
 =?us-ascii?Q?BEdP/2+6JGZr7hkYfde1YVGlYpdvHTFatinRtcggUDkQU899HRmfWgBTkcaa?=
 =?us-ascii?Q?kLEtYe2KGZq8ZRmgGhBD7HkV1n3vCFeXYF5oFt99qSJQp4HbfdMp+HqamSm8?=
 =?us-ascii?Q?9bR1HxylCggKYE9G7h+7eGdMiezAolkC6t2qcH+DPsOxDJ3zuSzr/FeArlDg?=
 =?us-ascii?Q?z8lv68E5aHP0mV70hiVs49ezLxCpj6H+qib5drWESLsQy5lEQ7AHXY9X7NxH?=
 =?us-ascii?Q?4NpYjoo2hSgXNsD+WRpfvyGLFnPjRS3/+BXqpg7zSEYs/fgk03wTVugQHWWu?=
 =?us-ascii?Q?GM+75KK61uuehX5loiPH0wrOFCM4VZaaxAWqNgHd3ODW8nCS8ZB7pr0N+LGO?=
 =?us-ascii?Q?nVQXzSoFz8Ywg4c0tNG9OCa2TwcIv1m3tmrnHJJ1TLavdwUlaM0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BkDQC44lhedWq0OY/4FcoOpo0R4U3h9S8iIFKpkKsoo54iYApEdsMx+8XAKi?=
 =?us-ascii?Q?c+SEAyfJ7r24PoJ3QqPpIO25vMbm7vm5VX039gbIcGbHh22A14lS4zGJCTef?=
 =?us-ascii?Q?eOLi1B/Q3NZvMtov6es1a4T4leErWsTFwFx+5pTgJNY0tUH4C3woivRy3hOl?=
 =?us-ascii?Q?pNQWLDUQXN3TmfRMz+heemotJrIp1jDM5Zd/5zBPJvm5d3tbn5NwIdqfivBP?=
 =?us-ascii?Q?IOFoXNGJbjZSkTi92AnKmRtedLrLqLU76fqp4kIbqnIsO37J5DB4hEDx0fYQ?=
 =?us-ascii?Q?aQ2s0JGvalV/AfMQGzgI3xBkgqsyrFoEEwpUQ4zgHj7XmHAWQx9WgDb7WgPP?=
 =?us-ascii?Q?Eh4IyYtJXJQcc/blMT58TNygCtZ0q3X2WcQpFHVC+O0FPUFzvZg2YKjpa1Re?=
 =?us-ascii?Q?0OEDoARw+nYf3zNRejK4exGPu1ksKZ8ud8tUN5kpm6B4tSdS2GJuKjjt3CwF?=
 =?us-ascii?Q?LdtJ9OA/YA0eZQQ/vVbnLxKmnTCFA/yU0aFvh5gUbxRuQp7MkJdsO/v/qv0f?=
 =?us-ascii?Q?dZ75mjYfmF6kGtpXSYSwR03INnG07tF2puo7q+aq/SpK6VwoyKgWNCs4Jow/?=
 =?us-ascii?Q?mK1Qtc+K/57TR2ws7zL/GiputW8V4p20TVGIijtyWJPsbNq1grndQ12PBna2?=
 =?us-ascii?Q?lKCZNIDggo/hWFn2Iy+nAa1qAxW1TNGT9hfLgwRXp1F3w061EwH2MVmXJ+D0?=
 =?us-ascii?Q?/dIiD4RBHgjvdgDFsknnNiuVRselZGN8GghexKsqH8RFuBX+tBcu95zhKAwC?=
 =?us-ascii?Q?KKc+itP4QICBWzQj8aSUnTjIN8OmnDiUEK8kvO6HK54TwWdw00jjDEKEv6i9?=
 =?us-ascii?Q?c7HxsoLer0LBERGVWrewqUVbRp6CZFaAPeKO+SV/4/i+Vv/vnWUs/507t7LZ?=
 =?us-ascii?Q?wxl+R94gSSFuyjl3iBT/zn3IKI8gB7VfIb01C7vjIRq0OJBhu2x+o6D5ItW7?=
 =?us-ascii?Q?bk9YpRpFvZvKKSCOQDeYdQjOjf+Yt9onE6PfzOoU524ibhKAmeK0Re8GjrYh?=
 =?us-ascii?Q?fsR0wFoIC4ndQ2wEh+HYwj+xLogrH88vhCoUqbHkdAN+IjcUxrLEb0JCGsIl?=
 =?us-ascii?Q?AhDCwtLVQwbGiGR0tSzdl2WkSHSbxbAmk1d3EJ718ADttZ3u4c8ocuYdDpJA?=
 =?us-ascii?Q?6oWiQRG5mllDlIepfUgbs985z923ygXfFEHrCj/jR8R9EaJAX81W71FMBkWR?=
 =?us-ascii?Q?f1v5+Gxrhgn9vuTgtZMAGD1j9KDBeotkav0itUh+GFTQ5e9KXTegW4vKvyqZ?=
 =?us-ascii?Q?rIEJqcQVkxvV6Q+70xAUfecXrdtq0Smbx2ejeNhB4bWJmiZpk+t0ykisYiYv?=
 =?us-ascii?Q?XrjccAYUgrZw+JNuadt6Nx5VKIH/L9uwiXFA6cxHHuLJfnWrkRDKkidF4FgO?=
 =?us-ascii?Q?n5uk0/mNhwZrVlOdDLixWXauO/2W?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14799ee5-99c5-4a49-940e-08df5c35e3e9
X-MS-Exchange-CrossTenant-AuthSource: OSCPR01MB15019.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:04:24.4710 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9850
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 09:25:04 -0600, Tom Rini wrote:

>On Wed, Dec 16, 2026 at 10:01:00PM +0800, Shiji Yang wrote:
>
>> When xz-utils exists, use xz --format=lzma with lc=1,lp=2,pb=2. This
>> reduces the image size by ~3 KiB for gardena-smart-gateway-mt7688
>> (274128 --> 271138 bytes). Legacy LZMA utils lack support for these
>> options, keep the original lzma as fallback.
>> 
>> Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
>> ---
>>  Makefile | 4 ++++
>>  1 file changed, 4 insertions(+)
>> 
>> diff --git a/Makefile b/Makefile
>> index b7e0cf5dc12..2ba1a6cc719 100644
>> --- a/Makefile
>> +++ b/Makefile
>> @@ -1359,7 +1359,11 @@ quiet_cmd_pad_cat = CAT     $@
>>  cmd_pad_cat = $(cmd_objcopy) && $(append) || { rm -f $@; false; }
>>  
>>  quiet_cmd_lzma = LZMA    $@
>> +ifeq ($(shell xz --version >/dev/null 2>&1 && echo yes || echo no),yes)
>> +cmd_lzma = xz --format=lzma -c -z -9 --lzma1=lc=1,lp=2,pb=2 $< > $@
>> +else
>>  cmd_lzma = lzma -c -z -k -9 $< > $@
>> +endif
>>  
>>  cfg: u-boot.cfg
>>  
>
>This is interesting, and I can see similar results too. How did you come
>up with the lc/lp/pb parameters?
>
>-- 
>Tom

I noticed OpenWrt uses these parameters to compress the Linux kernel:
https://github.com/openwrt/openwrt/blob/fd8b60429dd515cbcf580a1b89774ba5bc5a3d8d/include/image-commands.mk#L600
Then I did some tests and realized this combination of parameters
is optimal for the program binaries.

Test results:

parameters     size
lc=1,lp=2,pb=2 0002564c
lc=0,lp=2,pb=2 0002565b
lc=2,lp=2,pb=2 0002568b
lc=0,lp=2,pb=3 000257fc
lc=1,lp=2,pb=3 00025812
lc=2,lp=2,pb=3 0002589b
lc=0,lp=3,pb=2 00025a3e
lc=0,lp=2,pb=4 00025a93
lc=1,lp=3,pb=2 00025aac
lc=1,lp=2,pb=4 00025aae
lc=2,lp=2,pb=4 00025af6
lc=3,lp=1,pb=2 00025bbb
lc=0,lp=2,pb=1 00025bc1
lc=0,lp=3,pb=3 00025bdb
lc=1,lp=2,pb=1 00025be1
lc=2,lp=2,pb=1 00025c25
lc=2,lp=1,pb=2 00025c37
lc=0,lp=1,pb=2 00025c6b
lc=1,lp=1,pb=2 00025c6f
lc=1,lp=3,pb=3 00025ccd
lc=3,lp=1,pb=3 00025dd4
lc=2,lp=1,pb=3 00025ddc
lc=0,lp=4,pb=2 00025e0e
lc=3,lp=0,pb=2 00025e38
lc=1,lp=1,pb=3 00025e4b
lc=0,lp=1,pb=3 00025e88
lc=0,lp=3,pb=4 00025e8d
lc=2,lp=0,pb=2 00025eba
lc=4,lp=0,pb=2 00025ed6
lc=0,lp=0,pb=2 00025f4b
lc=1,lp=3,pb=4 00025f4f
lc=1,lp=0,pb=2 00025f51
lc=0,lp=3,pb=1 00025f62
lc=0,lp=4,pb=3 00025ffd
lc=3,lp=1,pb=4 00026008
lc=3,lp=0,pb=3 0002602d
lc=2,lp=0,pb=3 0002604f
lc=2,lp=1,pb=4 00026054
lc=1,lp=3,pb=1 0002606d
lc=1,lp=1,pb=4 000260a9
lc=4,lp=0,pb=3 000260b6
lc=0,lp=1,pb=4 000260c3
lc=0,lp=0,pb=3 00026124
lc=3,lp=1,pb=1 0002612d
lc=1,lp=0,pb=3 0002612f
lc=2,lp=1,pb=1 00026169
lc=1,lp=1,pb=1 000261a9
lc=0,lp=1,pb=1 000261b2
lc=0,lp=4,pb=4 00026298
lc=3,lp=0,pb=4 000262b7
lc=2,lp=0,pb=4 000262f5
lc=4,lp=0,pb=4 0002634f
lc=0,lp=4,pb=1 00026359
lc=3,lp=0,pb=1 00026362
lc=0,lp=0,pb=4 0002637d
lc=1,lp=0,pb=4 0002639c
lc=2,lp=0,pb=1 000263a5
lc=4,lp=0,pb=1 000263e7
lc=1,lp=0,pb=1 00026400
lc=0,lp=0,pb=1 00026409
lc=1,lp=2,pb=0 00026507
lc=2,lp=2,pb=0 00026541
lc=0,lp=2,pb=0 00026544
lc=0,lp=3,pb=0 00026942
lc=1,lp=3,pb=0 000269f7
lc=3,lp=1,pb=0 00026adc
lc=0,lp=1,pb=0 00026b0c
lc=2,lp=1,pb=0 00026b46
lc=1,lp=1,pb=0 00026b71
lc=0,lp=4,pb=0 00026d42
lc=3,lp=0,pb=0 00026d76
lc=2,lp=0,pb=0 00026db7
lc=4,lp=0,pb=0 00026de5
lc=1,lp=0,pb=0 00026e87
lc=0,lp=0,pb=0 00026ec5

Regards,
Shiji Yang
