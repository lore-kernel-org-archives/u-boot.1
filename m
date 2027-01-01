Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D043606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 09:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=07oNbTZx;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=EAJxUFeW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9E7D480B5F;
	Fri,  1 Jan 2027 09:43:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uLz-YliM-mTs; Fri,  1 Jan 2027 09:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C8AD580B03
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798796619;
	b=Vz1wDOH9ONFD2aMAz5ISPnZznEn+vdxFeip2dttyN0cWgmgdS0qGql9Jg0NvwClHWwY6
	 +nay4yfqzV2Gv77UhVuYI7RIhTQ6LmaMs2RxTrhzNI36biYX5Nlp3UE0nF+sDkoY//7+d
	 tczCMqLvVvqj5bqW5qDgFzwgA1XBAufzKRtqfMUkJmxTWwhpKDsbNN5k0qcArRdvyJcoM
	 JB9GTRyCKUQn1qGzKLSiHnc9+3Qmwhx0ntnLD7OxOKEmmqQuXUqLQFYI52uAVM9vgGWig
	 OvM3x3WiBqFOs9I91i+JvgAxPDqmQUYzigMbbryupTqs4V5OPyJfcYJ5Kgg+FtlF25A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798796619;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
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
	bh=SYAO6jZWrhSz/L/tw/BxmGV8qQHP0isqJnFMSGHKGsU=;
	b=KtTIL8nY+HMI9a4cav68dvwz8127x2maRM4/FXufcsHLoPYRbqSKnH9u59NgAYU8cK1a
	 c4JRKbHLhMCGm+UQ5kiswvAdkIBG/WyhYv/ElIbPpxcRE6Ct+1s+dxRxSAKGWwx+bGKWn
	 kUX93HvJh/C7stxd1zQlCP1o1cfDBRUf43MMWHjUHOpac91JTyKwjGNSm9/x18i8oWCib
	 tLQ6CNet6xLm3ISQ95z0cHK5SX66qPGobu0gM2PEIvITAAdeF2LXKmbJRKKV9VFVFRCUw
	 R5v6lzkUA4ds68NZvXUfIUgEXUaWMIh9zRTWdr5e5jGvi8Fgg1Ql7grHcgOXd7ERw7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=EAJxUFeW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798796618;
	bh=SYAO6jZWrhSz/L/tw/BxmGV8qQHP0isqJnFMSGHKGsU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=07oNbTZxh6cHkH5Xsvm5eYd7W4ikjeF/v0ilZ5CvbxAIZEjkRxtCv9JR7IODitzrs
	 4WeRuJTzNBx95WE1zjajuRI1Vltwty8oUTf1xGVB1ZGefwBha7RJpaiDDofVU2LeUb
	 ff16nrT3QodX9DxkxKk9vVlHCII5Hv+J2RLh9mXKylj+UfOTzUaUxsbk4S17k40ji5
	 PXhMulsK6pPeXRWsoag832vH5i0FPrQn7UfG3Za/vcdQ9jXU1yPwCxxqZpIJcDKVOE
	 wVNG+y+A0682oeo5M7H6QjWND2TqEW7ciauCZE08Ha+ih9OBQrtIDzcW12lvcHKfPx
	 K3eruSDFX3P9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8AD580B03;
	Fri,  1 Jan 2027 09:43:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AF293C4
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 09:43:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0FDAE80B03
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 09:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w98bUz_AdOCp for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 09:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2FF6080AD1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d405::1;
 helo=tyvp286cu001.outbound.protection.outlook.com;
 envelope-from=yangshiji66@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=EAJxUFeW
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2FF6080AD1
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 09:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SYAO6jZWrhSz/L/tw/BxmGV8qQHP0isqJnFMSGHKGsU=;
 b=EAJxUFeWcm95RHbt0xoZ5q2WqRY6WyLtBLI43ZD5VvuSWwgA82Ul+h3ebGtflH5xQAHMLXzAnYnukZXZq/cgbqFcjb5zxSKg8AeaN8MOG1dgg3VxjFyx0QLDxqZW/TutiS21AvtkZfd1g/npBJC8zLNvKVLP8f6+x0AgZRzNwNKwJTWw7/2V0DANjahV2IyOwvRoQseAhW0njRBC4L/EHxWLak4asv/diyoiXyBibArqGZec3yhRUMF5cKzllNx9QbV9aCO5XVH7Q+D03e3kh3SFACgifIh/Ydir7xGsVJ/2ygyH91DFuJdjRAZTRPh1ncWe74F1RLMjJv7kMpsUXQ==
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14) by TY7PR01MB15744.jpnprd01.prod.outlook.com
 (2603:1096:405:28f::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 09:43:31 +0000
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2]) by OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2%4]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 09:43:31 +0000
From: Shiji Yang <yangshiji66@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Romain Caritey <romain.caritey@microchip.com>,
 Shiji Yang <yangshiji66@outlook.com>
Subject: [PATCH] cmd: mtd: validate range bounds and adjust default length
Date: Fri,  1 Jan 2027 17:43:04 +0800
Message-ID: <OSCPR01MB150190AC84D4CE69FE7E4A5B1BC2EA@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SL2P216CA0194.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:1a::19) To OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14)
X-Microsoft-Original-Message-ID: <20270101094305.2257120-1-yangshiji66@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSCPR01MB15019:EE_|TY7PR01MB15744:EE_
X-MS-Office365-Filtering-Correlation-Id: e7d0449b-91c5-4547-a34e-08df67ebb18c
X-MS-Exchange-SLBlob-MailProps: AZnQBsB9XmrTkIzDOCxR6E7nJ4I/6XZ7EsbOcdBSyDkbEdzophx6fnJsNGtofuOCwZKTDvq7hMtPLc/y37jNDQ90F7C4IOD8wCbZOUhIVtuJ9kwSgL0BoXJP4npbgYY3hBYXvrG+SUFVUHkk1AQ2jR7d1W/IZ5zbdI0rgislIueWdwM3PwzYpoO/gbp7iRdXJNTrAJCbUh2wtop9OIdGbF+CrAo6JYvP/kaGguuyrcPExJnIqQRkTXKtZTn24xddj2NPmfiXKmUJIpKd67A3MeFf7ixmv5yk3BBIgSQHaT9kNT2tpix2OAaRsn4DaOiL9R/rPXNszvyqB+OCIFyZNJgIl61fXB42EFvLFel3HW9m3mC7HcaC21jyX64MHVW5JfeNEh1ascdiJp+yiPhq2j/GICNha+FitQJbdp0I/JshLdL+72yo1Bk57GvGqE49MN6loK5UVNTZG1BZPrJ2Sa+P6y3Lz6MueRTvTW6Mg/Udaw0TzbGVnb4wcE1Y36VMS7vqvBsEl21lwnbWEh0olFpb1RPQ5LipKoCmyin3ypiWw988zgv7EMp/VoHvq7jgI28UiFYZoCBYh8lYXUKfNzsrT1/ijgwL0u+aarFiYpoFza3BMPyoxEbcWz7h91sZ5U7DrzmcX5xHFLd9eQKp/9ZTdRC92f+aNvEqWeAJTR4zZsT8IKxPok+kxEW/xQJRG5VSDM/6W/WNBsd7YJGfDJBG1MsALy1O46Reh2CM6OR9H3heBkO3EzzjKV0xugagbkQv7ND8azw=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|19110799012|8060799015|5062599005|23021999003|25010399006|4140399003|24021099003|15080799012|24121999003|22091999003|5072599009|51005399006|260925184616899003|261223233016899003|40105399003|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?SvFRb/6th9BJlSP0eRJ4UB/h7s6EASvQ8bQiqZBr0MMjk6xVt66vZM6tNihp?=
 =?us-ascii?Q?BRI22O3w4L6CAmHz7/13sG4/oEmlCz1j4KtDCavqUNsUuH/Z6HlrTX0qZcWR?=
 =?us-ascii?Q?yzajpN4lOfwfbxf8r2RCid9+7rvK+MmVtjv+kqZdoD8S+F08AgNFQvJfhFvU?=
 =?us-ascii?Q?8dzpBL2hSuE3QYFimCS7/GrYzXU5p8jCwAmdyLGP98FftHmpozan3mkfsAaD?=
 =?us-ascii?Q?JFiKfZjo7T0sHsmpON3Y2hANo5a+U2rMwu8ZbTyd1gGntDzKmXS3enwva1i+?=
 =?us-ascii?Q?MY6VntRnN7Sj5yGI2WehEZTOScrlNJo4XCtJ7Hx0o71VYU4iF8BAL+zamlKb?=
 =?us-ascii?Q?brngr1Nfpv8kjIooNAXzeCGJvLzwx8eTFnCdmn7OhGSjScykRAV4SbJOrzCw?=
 =?us-ascii?Q?sXfMU1yJO/x159NpQw+3uOkCGSfy0/bVq/hGHBW/c2HRt45rk1E7rQNIr1MU?=
 =?us-ascii?Q?nGMAx7dm8LdhTtRwXxiucrK1+xzFRbLCKXGCaRkEMrlwVWL9w/EcXGP5NKHH?=
 =?us-ascii?Q?lf0cU5Hz9PiPHrn/9xMApzsVNQbAM6CWiOolrevw9iZgH6RC4Q6pF0OGNRX7?=
 =?us-ascii?Q?JUHtNpD5wJIM0vMTYwP3LHNeN6D+NfoP9/YCXDIUXr399uX/KiJ/BOsBeXMi?=
 =?us-ascii?Q?kRmRs2f8SjUdxdjA2mve1rE6jf6GEsymMQsfrZW8nspZAkh+Avbf0Ou09XGS?=
 =?us-ascii?Q?qoOogvZPVqhO95IYIEcqLTmnlDwuckaSw9QDB5f0DkRcwhUNN3mlDiuyOA19?=
 =?us-ascii?Q?V11P8gy4RiELb2dqUt6jLw7C+zj5mqRGjnPlgoqo0TLFoa0FlfPI5/rnUfvU?=
 =?us-ascii?Q?hc0+GcMXckwaKSxQphlpx08m/+vQaQyw98W5wY/MCgIfKe46nhqdAUw5pzPf?=
 =?us-ascii?Q?2d2xXr2d10PmeS9KxHPk7fPQYFyBRaR51LFe9lhQo1SVyEWpIbdzW20JTXpz?=
 =?us-ascii?Q?Yw+OCJib0AzUSUi/pzPgoRrJCxEkCJVaw885AGq74x3DpVXhnd9fVYUiTx3g?=
 =?us-ascii?Q?/gifkWPfsTN1Q92GHzXMquo0nZbREgjCFNVRJyQtG+qI1XYbg5JEW/ULffYf?=
 =?us-ascii?Q?RyTEJL4+?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?L5G9xj6WXGZ6Yr+PfSn6LN87DKFUuRc4TJbmxMpNeVt7asVsB9elPmB77YHQ?=
 =?us-ascii?Q?0KVcQ5aXLhjF2ZnUXBT+9+4OdUQutWXwPHo8/hbLxxRZfCyK9i0pIsZ0IMxT?=
 =?us-ascii?Q?WIqJkcsYFpE5a5s8ttOYe0dVxQdnpxt94p/nvfyo0rPOsl/5woe497gC7diY?=
 =?us-ascii?Q?HRgBHfvdvSovd8yqgXurrgnKELhhz/n4YuF8uGCGaaeeQvyZX0NDr7CyPY69?=
 =?us-ascii?Q?131Fqw/xl12UTvETDCWfZj26lNF6tmPkNhMG9A0pNZvefSaM4b+bnaXJopjJ?=
 =?us-ascii?Q?7xatLDjFIZqr/BGDuGPV3Je6ePorduPk+WDO4chlSYA+DVWHamZj/1k8B/U7?=
 =?us-ascii?Q?pNHR4s7gYDxUiDkrRPQTf839kdh8tC9VvNHxO4JX3RhfpCYxvc/e+XG/3aQV?=
 =?us-ascii?Q?ELYGePMoIdheH5ppqmDsDop1giaq6TF9BWc5jZvMe5lAQNcDjlFs6ZfvU46u?=
 =?us-ascii?Q?O5n0Yi4E7VXQptZmXay7kUoBW6pHEW126bMnrjQeXdebuUMz/eOdnoGPFIOW?=
 =?us-ascii?Q?KicA9iiET89b42B5zvTfyd6kZF83+9NSALGtuZIkla2nh142d4Zrh9W/Lj2I?=
 =?us-ascii?Q?4V1ytnAzobvjEvwdd0sv9XsCQrnKcwjfh7labOqLiXMRtKKlXywOERCnY5x2?=
 =?us-ascii?Q?2F5RRv7jis6RFzCYRkZWk1d5SHQcEKsWuEe+lmKGUMK0+hBNUtZWXXcDNhX2?=
 =?us-ascii?Q?6XcQLIWDIbGwNN8fAlE3Os2uzCQCn/GOV1g+F4PqswXNNCKR9BU+OhpvknEC?=
 =?us-ascii?Q?cS7Hh10oySGzUGes1df0/0AvV32+h/aqjJyhLvLOxsm8i+FoHy8ysi4QCmjo?=
 =?us-ascii?Q?NuThv598v8o/IDvQ6JpwY59Ec0bN4Ig7KMK0WqJvv2IbFrI/s2mGSnvRsLYU?=
 =?us-ascii?Q?vQaB8riG61jG1wtqRH8Ur3piw+1Seq0z3veMUPp8+2OB/dlTh3xW5FKup2LL?=
 =?us-ascii?Q?F6pN7io3Op90ywRm3H4O8lvqF5y/aYZ2PCKUxBo0LuMYrJpLDUm98cKvBRhc?=
 =?us-ascii?Q?gBCSjGjZ+WwRa9MZogAcOgkGKl44PiE99a5lnf2HGGCDmmUpslR7BEIxOg6O?=
 =?us-ascii?Q?SZ+pYR8gBrECDPsvb7/7B9TlrGPk8e0A6c1z2U7RKdr9V1roqdkxs66bXd32?=
 =?us-ascii?Q?u9r7mk90GsCdrdjILyruE6zQ0cDaOdMN1AVlg2PhdsWr2ik/QWPys4XB5s6n?=
 =?us-ascii?Q?cSF19Vx7GZ1wW6cR9/stTKdyE3OUVqn76Um6po4XvOqQrwd7op3BnT/bZQBK?=
 =?us-ascii?Q?gORhfSSLc4r3Lk8+2wutDhJ5dI498fzb9xrZc4t+ea7+svGC7bc+6F5LHX46?=
 =?us-ascii?Q?dvDnYyn2+EdvcsmRQJqm48Wxn/9+mWfMphC+dQ4iEZY8OFK4kATR/zeGIs6K?=
 =?us-ascii?Q?l/XdHOglKDUqKTJYxrcJpiPu9KNb?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7d0449b-91c5-4547-a34e-08df67ebb18c
X-MS-Exchange-CrossTenant-AuthSource: OSCPR01MB15019.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 09:43:30.9512 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB15744
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the mtd command allow access beyond the MTD boundaries
when a large offset or length is provided. In addition, omitting
the size argument always used the full device size regardless of
the starting offset.

Validate the offset against mtd->size before computing remaining
bytes, reject lengths exceeding mtd->size - off, and default <size>
to the remaining bytes from the offset to the end of the device.
Keep writesize as the default length for dump mode, and update the
mtd command help text accordingly.

Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
---
 cmd/mtd.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/cmd/mtd.c b/cmd/mtd.c
index ed827accfb5..479a0c09ded 100644
--- a/cmd/mtd.c
+++ b/cmd/mtd.c
@@ -519,8 +519,13 @@ static int do_mtd_io(struct cmd_tbl *cmdtp, int flag, int argc,
 		goto out_put_mtd;
 	}
 
-	default_len = dump ? mtd->writesize : mtd->size;
+	default_len = dump ? mtd->writesize : (mtd->size - start_off);
 	len = argc > 1 ? hextoul(argv[1], NULL) : default_len;
+	if (start_off >= mtd->size || len > mtd->size - start_off) {
+		puts("Access range exceeds MTD boundary\n");
+		ret = CMD_RET_FAILURE;
+		goto out_put_mtd;
+	}
 	if (!mtd_is_aligned_with_min_io_size(mtd, len)) {
 		len = round_up(len, mtd->writesize);
 		printf("Size not on a page boundary (0x%x), rounding to 0x%llx\n",
@@ -648,7 +653,12 @@ static int do_mtd_erase(struct cmd_tbl *cmdtp, int flag, int argc,
 	argv += 2;
 
 	off = argc > 0 ? hextoul(argv[0], NULL) : 0;
-	len = argc > 1 ? hextoul(argv[1], NULL) : mtd->size;
+	len = argc > 1 ? hextoul(argv[1], NULL) : (mtd->size - off);
+	if (off >= mtd->size || len > mtd->size - off) {
+		puts("Erase range exceeds MTD boundary\n");
+		ret = CMD_RET_FAILURE;
+		goto out_put_mtd;
+	}
 
 	if (!mtd_is_aligned_with_block_size(mtd, off)) {
 		printf("Offset not aligned with a block (0x%x)\n",
@@ -1246,7 +1256,7 @@ U_BOOT_LONGHELP(mtd,
 	"\t<off>: offset in <name> in bytes (default: start of the part)\n"
 	"\t\t* must be block-aligned for erase\n"
 	"\t\t* must be page-aligned otherwise\n"
-	"\t<size>: length of the operation in bytes (default: the entire device)\n"
+	"\t<size>: length of the operation in bytes (default: remaining size from <off> to the end)\n"
 	"\t\t* must be a multiple of a block for erase\n"
 	"\t\t* must be a multiple of a page otherwise (special case: default is a page with dump)\n"
 #if CONFIG_IS_ENABLED(CMD_MTD_OTP)
-- 
2.53.0

