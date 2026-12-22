Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADA5606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NxiEnDWL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZKmnHlg6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPL04P3+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D94DC80DDB;
	Tue, 22 Dec 2026 07:26:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCrde9kWLMZx; Tue, 22 Dec 2026 07:26:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 120F680DC0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797924379;
	b=Rt1ZZaVMAaSimYuOwRj6vDioVhOf5wNOeEACed1O0z0X2miD8wHct6d4Q8ZSb0uJp7pw
	 YtYJlyb4JcWQGpMI3nsiDioPgQGQJHsI+zjVKxmkMUtmER0nJYg6gS/nbg7/fd/NsviWG
	 Z60PvC+KDgjjiw2I783aZ2N7XY6bdCAX2vsl7ZWie77/egE3wbGuKfUV5TZ7pLy88jufT
	 0D0iKiI+eOMxq/vkLqsh0aL8i50CQIP4scIF+kz9MzTsoyHs6eUbGXfxOtNijBCO5/iI3
	 w2PVBWvsWXdcjLmnwL+NuabswIo9Szk5J15ym+G7mbMiNCIOqFCFfx28zQnwVGvU3aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797924379;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JLZOdGTzLhmU4+2gkt0IJHiydS0M09hgafxTr91A+ns=;
	b=GYUse7MLclRumEiMTk7tOhtK7qmzlho9+xw//46u/i6v/SNsBudu9hslhQ2KPYrVRma6
	 XniIV/4gzi5UXtqb/Vn/A5x1ZpHlIMvr5qU8C20Ht5JQy5fje6tda2b8/Bngb6BLqDJxh
	 0WymUCFkfN3ozkAmiY7afOAnlTuX0fkBrOQpbWgSy+1RcMzunu50WjFZOPOkyFGvQ/8Cz
	 F5my4KYN/umnBK7IQ9HB4602RIxtvkSNiwj64di5zOd46NBOmsVzGe9+5D8fmUS0KWLM1
	 E7oOd5JfXk3luIxXqfo/y4VM/XO2qlx/XklBcARZs1PEkntf2OP2iANoFkbL0heaDVA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797924379;
	bh=JLZOdGTzLhmU4+2gkt0IJHiydS0M09hgafxTr91A+ns=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NxiEnDWLD8gFaagrGyfz9oyw6HDuPyKstnvoA6V47B8NDQAriQKssPc9Re86Kvb5e
	 yWvKpQucfy8no9IV7FZtzbtYz6uO+uJfg8mp30nBUzBZvJ0jaSg0b8DOdYeIHLqw0y
	 hZivlwdq2iZJHsx0giw3Zr8QrEAHqyYgpIOmtbzZD3QZOaUuv9U/u2mOFHsoopmJ++
	 AdDdF3n1Khqm2sKs52cJK7PDv+Z3vvT3GoEfd/9skQjn98rRVFXyRQ98b507vNx7YU
	 tVIlOrBEcjOaqdenNkTkSoX+CLp6ltj62PhimkH2zxWvztXUw1UUgU5omY8/zrduXK
	 9UOTI3qmqub2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 120F680DC0;
	Tue, 22 Dec 2026 07:26:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C3493DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7EA624062F
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a6ZuGXuj8Wry for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:26:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A819405F0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZKmnHlg6; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=TPL04P3+
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9A819405F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:16 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5UpHu2516014
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=JLZOdGTzLhm
 U4+2gkt0IJHiydS0M09hgafxTr91A+ns=; b=ZKmnHlg6ZrNvKc8DHZdjP3nQBK0
 +W+9pl6BuTAud41wu1YMyUyOoDAIRkowU6lWkAwbRkxIMj+yyjqBFTy1+4qFb1iR
 bycgIv5MHkdXjaFPiYDct3t7Sqttedt2LlcCPwPRLLuIPzfX9Zkl70koQ6q2I3Aw
 /wAuZ37dwtyLd9sxmXDhjO7ySEID1ea8cwy7FjLne0DUCX1GKsnGIfA+pTC+b5Xa
 ZZurAFvnSkLOiJLrjrX/6N0SVUAErErnzwNXHlVpnG9CtC0bFADVPqNdbObv59vh
 UBSh6+O/9beefMOpshlC9B/8/MHFd4gVFTMp+hNzPEQ5YM1NOWDIgkYMInw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj298kjb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:14 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5fdc87860so659538c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797924374; x=1798529174;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JLZOdGTzLhmU4+2gkt0IJHiydS0M09hgafxTr91A+ns=;
 b=TPL04P3+vade+n8OLS6d8SiKRzxgFewGvP5EKV7gC8Fnh3RuGbkKYPmLOXAN813fJ5
 6oUBij2HPecwsZFGBAJ5OuUpXYKvUnwkj8gEDjDTNeppWn4mnQfjGZAeN/brIizJ014y
 HGs8Tn7xkDDzPqeHfxxfjXX5ICzrNwNBvXTkUlcoK5MiCjb/Esf6fEShbGcGfJkADmuR
 v8lB0/nyPT2If4QOVI56km1LiSG1CaywYkfRGypMqabsAnzayatY5WfMJNkmIs4UDj20
 I5+2H7PxOId2J5+d3QqVxUsQn/mLwEYCakR+HPB6b41HGWfnQ5QMINbNeSUDyJ1qdoqn
 cMxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797924374; x=1798529174;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JLZOdGTzLhmU4+2gkt0IJHiydS0M09hgafxTr91A+ns=;
 b=L00grf1H9mzVaWP9/oBA8c1YQ6l7c3g/gC7eExOGdbPqUuZLI29x/nT7WIknEECAfN
 SNbhRxTJkIXK93U9B4H4yypT/XjRxwMeXJYRyhnurFa9krbBLVg122ylbt4ErmvBPdsz
 3aVTbcenvq24JqCSb/ZKtgZlfC/kS7YY4wGnLIuQaZ1SleVmUT8uih0dpzcN0p2BVaEH
 8Qgn9AZTmkr/u45Iy4ubvRSpLLBM4jr/Y+dwCi+lfiQZHQe0KvfwfO13Lx6ESt9Vv5ho
 Undw0q11mXdn6qBYVm/MfZdWlkOD5PZUZP8figC5Gh8oyqcZtHpUdbd5ctALXIcgu30q
 4Czg==
X-Forwarded-Encrypted: i=1;
 AL+hErEnGhQMNaBtk3M9iLLyTC3JkCD7evbBj0unYsxV4TphznRQyld5Ut634lsbM1P56wAvkBp+E2o=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGAtz3XK4rQQb6V7Tm4r/xcEt39UBNRKPefUoOSny56C3uGopUL
 Fj0mS+ndamNCpx0xVWvapc/3Y/6hUUG4fCvwK4c+wmSVbs/smo4dHr54HZc/nHU9qsQiEUiPtR4
 WL2Zjvwi9WNXYLFfIO0Epw1/iPDHsUxK1cQE2Wpp6cHzvVm61oB3kpzec23WKQdTYlnIuKAA=
X-Gm-Gg: AZFdTZfbZ2FqY480a9jw/4PnqVFo+57EZUr/j4jUBDSHBSH4AKkni6Ejk1rywZHGdSv
 4ggN3asy5sTldvYdhQc0/W+/quIO6GrCedhFOZzAqrk0Nor8AC++5jNOaTfHtAwVhVwuCQl+KCp
 dSagsSAKE0lThJ3u2xaDvgntyn9NsHXoCWdskqDYQJjUVp9FHZ55FzVZxnQ4N+MDGj6RP1i8jx6
 egihs6p5g7Or6tKlALN3pXrvcdYfotBb/ZThg/kDeMsUA7+IU0nJADx9F5rWIsjjY3nmvzbujuY
 W8nN3bOHpgpj5kkjUM7hJrOUqTAGk6fddDEo2nB8zTzwTsi5n4Ofi3Z9UxYBQYFJQrGhSwL+6Kf
 N0FJ4u+/8OpTnQExg4FRpKA0NUvCYKzrEfvp6FYoxyf5/3pvHeVkBqgi4N+FPkWpsxz4LkPC6ws
 eapolXiRqfZG3P/Of8jOdMoXjrvZLvXCSxtzPSMXDewIxXkBSBg9SCa6NJOEHDbjXNgSzADhvHR
 i5g0us=
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id
 a92af1059eb24-1c9b2109cbamr1018154c88.1.1797924373878; 
 Mon, 21 Dec 2026 23:26:13 -0800 (PST)
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id
 a92af1059eb24-1c9b2109cbamr1018121c88.1.1797924373301; 
 Mon, 21 Dec 2026 23:26:13 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm29595925c88.12.2026.12.21.23.26.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 23:26:12 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com, xypron.glpk@gmx.de,
 ilias.apalodimas@linaro.org, balaji.selvanathan@oss.qualcomm.com,
 david@ixit.cz, Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 hehongbo918@gmail.com, kforce@gmail.com, tomaspaukrt@email.cz,
 jbx6244@gmail.com, aswin.murugan@oss.qualcomm.com,
 naveen.osdev@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 3/3] efi_loader: Skip serial console-size query when
 disconnected
Date: Tue, 22 Dec 2026 12:55:43 +0530
Message-Id: <20261222072543.180047-4-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
References: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3839XcBnVNmN
 wVXISO/KLUr/PvfkcVtJWZ2DAkfRf3K5tds5rA8y6/qVRdIujUMd8scD+1pC6lZSxkL/ubuhagV
 WQr3t47dwOZ8Gib6IrZ3ACRCckDOao4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4CnakBbdgRZs
 eOHSd1dsWGk7f+oNDzoSY+1PN78Pu4ct05IMX0UHsIbK/S3ua7qZ8BX+iiJ2esxb/U95nMQi38r
 WGIwO6SIjdbQOmhyrigtBDtj4zO1sFNSRoeHxM2qwtZh+lBL7X9joe3T20fu1Dr0WfIqlNB7esp
 KviH5iM08LXvJK7l/SNTQyM26HzW2UyVbLhphfLWsz0HlHX5ylzWf/QKzVIIQUoKRC0jSM0X71Y
 XnRWAB80NXcLnoDUfvQtLHjXVylH0jbuPEGOd2HlRiSk0Bs9ZDuu7Nmo61B6u7AHIELgO3nmF8V
 yRymQbUVxVdHwawxUsH0R51lByRIsazNl4GNEppe9Iw4AnUYaWCyAVHTn0/nOsjaYBJzhROaOvk
 qIvazy7ZRrOfjaoCAGWtLG+1TsTU9aBP1N1RmJKMXW7pm1h8dBISnAfgdaVegsdQj/8IyJoosp8
 rAzBbsSg5wUYjPmoVPQ==
X-Proofpoint-ORIG-GUID: wyBQIq44PLDBASuNorIPcCNrTD5S325e
X-Proofpoint-GUID: wyBQIq44PLDBASuNorIPcCNrTD5S325e
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a2616 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=y5GyCA9tOr98g8uonv0A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

efi_setup_console_size() falls back to query_console_serial(), which
sends an ANSI cursor-position query and waits up to 100 ms for a
response. Without a connected debug cable, this introduces an
unnecessary delay during EFI image startup.

Add an optional is_connected() serial driver operation and a
serial_is_connected() uclass wrapper, defaulting to connected for
drivers without this operation. Implement it in the MSM GENI driver
using the existing cable state and skip the console-size probe
when the active serial device is disconnected.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/serial/serial-uclass.c   | 10 ++++++++++
 drivers/serial/serial_msm_geni.c |  8 ++++++++
 include/serial.h                 | 24 ++++++++++++++++++++++++
 lib/efi_loader/efi_console.c     | 17 ++++++++++++++++-
 4 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/drivers/serial/serial-uclass.c b/drivers/serial/serial-uclass.c
index 9be2ad270ad..7b96cf37638 100644
--- a/drivers/serial/serial-uclass.c
+++ b/drivers/serial/serial-uclass.c
@@ -470,6 +470,16 @@ int serial_getinfo(struct udevice *dev, struct serial_device_info *info)
 	return -EINVAL;
 }
 
+bool serial_is_connected(struct udevice *dev)
+{
+	struct dm_serial_ops *ops = serial_get_ops(dev);
+
+	if (ops->is_connected)
+		return ops->is_connected(dev);
+
+	return true;
+}
+
 void serial_stdio_init(void)
 {
 }
diff --git a/drivers/serial/serial_msm_geni.c b/drivers/serial/serial_msm_geni.c
index d278d606645..4172df7ff1e 100644
--- a/drivers/serial/serial_msm_geni.c
+++ b/drivers/serial/serial_msm_geni.c
@@ -532,11 +532,19 @@ static int msm_serial_pending(struct udevice *dev, bool input)
 			   TX_FIFO_WC_MSK;
 }
 
+static bool msm_serial_is_connected(struct udevice *dev)
+{
+	struct msm_serial_data *priv = dev_get_priv(dev);
+
+	return priv->cable_connected;
+}
+
 static const struct dm_serial_ops msm_serial_ops = {
 	.putc = msm_serial_putc,
 	.pending = msm_serial_pending,
 	.getc = msm_serial_getc,
 	.setbrg = msm_serial_setbrg,
+	.is_connected = msm_serial_is_connected,
 };
 
 static int geni_set_oversampling(struct udevice *dev)
diff --git a/include/serial.h b/include/serial.h
index 0a707ca730d..eced408d8e0 100644
--- a/include/serial.h
+++ b/include/serial.h
@@ -265,6 +265,21 @@ struct dm_serial_ops {
 	 * @return 0 if OK, -ve on error
 	 */
 	int (*getinfo)(struct udevice *dev, struct serial_device_info *info);
+	/**
+	 * is_connected() - Check whether a remote terminal/host is attached
+	 *
+	 * This is optional and only meaningful for drivers that can sense a
+	 * real transport-level connection, e.g. a UART that detects a
+	 * disconnected debug cable through a sustained break condition.
+	 * Drivers that do not implement it are assumed to always be
+	 * connected, so callers must treat the absence of this op the same
+	 * as a true return value.
+	 *
+	 * @dev: Device pointer
+	 * @return true if connected or connection state is unknown, false
+	 * if known to be disconnected
+	 */
+	bool (*is_connected)(struct udevice *dev);
 };
 
 /**
@@ -322,6 +337,15 @@ int serial_setconfig(struct udevice *dev, uint config);
  */
 int serial_getinfo(struct udevice *dev, struct serial_device_info *info);
 
+/**
+ * serial_is_connected() - Check whether a remote terminal/host is attached
+ *
+ * @dev: Device pointer
+ * Return: true if connected or connection state is unknown, false if known
+ * to be disconnected
+ */
+bool serial_is_connected(struct udevice *dev);
+
 /**
  * fetch_baud_from_dtb() - Fetch the baudrate value from DT
  *
diff --git a/lib/efi_loader/efi_console.c b/lib/efi_loader/efi_console.c
index 8d076058280..025607b81d0 100644
--- a/lib/efi_loader/efi_console.c
+++ b/lib/efi_loader/efi_console.c
@@ -17,10 +17,14 @@
 #include <efi_loader.h>
 #include <env.h>
 #include <log.h>
+#include <serial.h>
 #include <stdio_dev.h>
 #include <video_console.h>
+#include <asm/global_data.h>
 #include <linux/delay.h>
 
+DECLARE_GLOBAL_DATA_PTR;
+
 #define EFI_COUT_MODE_2 2
 #define EFI_MAX_COUT_MODE 3
 
@@ -371,7 +375,18 @@ void efi_setup_console_size(void)
 	if (IS_ENABLED(CONFIG_VIDEO))
 		ret = query_vidconsole(&rows, &cols);
 	if (ret) {
-		if (no_ansi)
+		/*
+		 * Querying the size over a serial line relies on a remote
+		 * terminal answering an ANSI escape sequence. If the serial
+		 * driver knows no cable/terminal is attached, that answer
+		 * can never arrive, so skip the query instead of waiting
+		 * out its timeout.
+		 */
+		bool serial_disconnected = CONFIG_IS_ENABLED(DM_SERIAL) &&
+			gd->cur_serial_dev &&
+			!serial_is_connected(gd->cur_serial_dev);
+
+		if (no_ansi || serial_disconnected)
 			ret = 0;
 		else
 			ret = query_console_serial(&rows, &cols);
-- 
2.34.1

