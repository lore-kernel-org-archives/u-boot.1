Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644C5606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 13:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XrNkDJ/6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBtOiKy5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ayxPTzL8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD46D60A45;
	Tue, 22 Dec 2026 13:37:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PlTUnLwuQPtm; Tue, 22 Dec 2026 13:37:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 87C85608B7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797946623;
	b=R+U8G9NwrJQsbe3vTNMj1eJskfBycH0a2p1oPLy5fQtz7cbqpP2iuuGx/71zcCorx1Tl
	 pXZucAiMZFQmPnpeEO3KtLAnru1L8AtYaeyA4HeLwILBbM87lWwMIZ8BCRq0Hiz60tY/5
	 oYa8tYBSit9gHOe3eR7UUOxZeigqTOmBve3oeU6P0SwuSTgKhsPgzJbCXmVGBaDjl1DEq
	 1+90Zoe5WjIPLT6I4myQoBGhghzkE5Of5tWqmilG6Ci4YGs2V+GjGfCzFsMCFnpSDlYSD
	 pNrRBWlKPe6NpFdhZo1yI9UPVwXvrKZxVGxWYZCCN07LurhSCZ182czUBIKQVXLOyGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797946623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Q0+43QR/ROvtdHb6ecZt2I0hki0ToZRem6PEVWG0NJc=;
	b=HdDaoVOK90CBZqt+pfuYhZ0dI4Z6Jj28HTPi11fMVtQy9c/kGP3/q5Lf5pBA1TUPTjcB
	 pr/nH62RZSP7Z1fyzWrPha9Lt8yJfgFxTAtlCoYjEMDYR6nLDbwxUKO0aEYWxDdJcKiwd
	 ZlQS0wdtj5LU0Gofp8hpblDH6VBGXE/7kjk7WibY7syWFV+iKs4NfwbUzsf+iAwvPCIw6
	 FZLzv36w2YEcEyu06RSztO38iCtUMJMqSJeRQ7+eObLqvh/1IxuL4WZhufg0yIFs3yzSZ
	 agY0653NMWPTxUuzLO2pa00Ef6A48e2x7enTJpcM/jW2k2AcY3/PXjziFZuRj7De0UA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797946623;
	bh=Q0+43QR/ROvtdHb6ecZt2I0hki0ToZRem6PEVWG0NJc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XrNkDJ/6+5W1hSBHIEj3TMRrBGnFwdhe2s8QbL4J7Ldufk5hmcLhaBUmVW0uUXHjs
	 aYGZXN5MYsTwZ8+9aWNXl2hG9AHZmh0ikX7UPtTS108VYhQ8KAuFwFqlDyZbP+h02d
	 lAioN9oB7HaJOEbnl5LK/KS0WdL9v1b78Wpk1ybkyMJGrJUE4WnsKg8ZmJ/KiA+ED2
	 ivJmL0MVjh3aQtrm29SNVcv9aq3UcHQVYDjRaqmlcxH1oSAdMcF1LY/IskcoOIN36c
	 i8tqxPqLBAYIBtrj4mAiSkZAw+MpLV/XpiaPnuNnwBCOrF9nDIwfzSliLPFLijVILW
	 eODj/5JTi8MYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87C85608B7;
	Tue, 22 Dec 2026 13:37:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7805EF3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:37:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7182B40656
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uqceR6ym6BDr for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 13:37:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0651C40635
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=nBtOiKy5; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ayxPTzL8
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0651C40635
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:36:59 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMDY5Xe3380641
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:36:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=Q0+43QR/ROvtdHb6ecZt2I0hki0ToZRem6PEVWG0NJc=; b=nB
 tOiKy5hn7JHWyIIikSnP5sqH5eUkp0aNa1zmZtkFfvYK/ZDKJ7UqA5r7akUjj3p5
 zh4/m5HYjmKsjhQciqC/MBgdtHQlWzY9nCDUKVi4G/I1yFc4Dsjo2D3tClNuiXi2
 7sciNKQgzN6l8FIBNS3eBxBNsNucSQxI3+GlSDAsuAqZqhyvcEjzmfutEtA2oWzL
 Itn30vH87WYuZCeZEwMqQDR56eyI6skIjB8mWu6Nz4qw4LV06eaAGfgnUHaTMAKS
 zkQrQk5U95OZAGpNtV8Yx4qKCJZG2Ke15rTqAB14950doQr3PhXdOdA8lOijwk8H
 YC0poaU0AYCaa0hhpTpQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6k3uq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:36:58 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-8b9128f4089so13484477b3.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 05:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797946618; x=1798551418;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Q0+43QR/ROvtdHb6ecZt2I0hki0ToZRem6PEVWG0NJc=;
 b=ayxPTzL8DsXHT+brgfxt3Z+oUy5NqR9uuSYJdN6Acz09bpfHXTkwaWXBWmXfnKzpDw
 v5ZRABDCwl65szwCc4IBcQFnEmgj4l+eykWth2kow97mYU08MIP+xB2R9u5caI+VAXEW
 eQA7D9xgVxtxDPgZNIqcPDEokl411OCktBLa2XDpPTqSUeLJvs58p5GsXxmaZnsLJbec
 9PLQ4t/BGZ7x8WtApNuRECLYEaX7PTzkS8eYVki5+gSUBUaVgpbn3jGwpXwBjLC2Lijk
 CtbUpBm5A46pk1InRzvSc1J/7DeX/p7WY10sCkCfzXFwbJ1iJAv144W6+akX87/pwSu6
 3F7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797946618; x=1798551418;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q0+43QR/ROvtdHb6ecZt2I0hki0ToZRem6PEVWG0NJc=;
 b=YCIaomnl5Zl/SI3/rc+iyD4dQv1d4kdJSQuQMXo1w+RQRedpCAGVDgBoRObdT6rCx+
 qOx4QYAdBuyJcgtJtmhUhUhhWRPDL+ddgOFeMvbTAZcHm3ZFndkV9MEsjUrVnZI4hsEV
 ZRgAHm3OT+sO5fscIQPoVakASgNydaqbAPLnVEeoz4EqUzVjhUStCdpTBoxmgtqvNr51
 EAMSol3fn6uKaHD0+qh7TVMGjwuhJE9rikIQ9sc3F3mQ9KXirniTYXKRXgRb3Cx968Mv
 IzXjkgCMYIFJ+iyeFDV58B6QbsqHl1EA8pDQKROxLit4Ugp6zjv+vqo94yX5iUGLFhfN
 tmrw==
X-Forwarded-Encrypted: i=1;
 AL+hErGRhXHhbBL4LaonGXwVbcOAY/qbvuwmepHF8aG2L+0K74m76i8Zu7C4+/rv+/Z5ckTrMH5ELgc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFhCwkaRGb0Q3ijK3FjJuhah1XAd9C3TL5nPxaLxC+m1hBZKI7G
 mLispDzYaHqObHzeJLS/80P4qqBJHa4X0/TtDiJRF/1H/QWaKfRUMUL90W+vtNxFNBRlyCyTx2c
 Lf9Hh1RhS5/ddg7Nn5Erj8i6lZnYEJOQr0alwZXW2xJFHtSHJhadsk/V1dWVPLePbe41Ccok=
X-Gm-Gg: AZFdTZdnQFjwj147H7Is+NaDmY6NYcIrxcFcwuvTwWUr23P6yhSLFJVVseRVf07j0XP
 lyzuHoKtodMjd5FA2sFa6HzHP2PNN1NC/ln/U8ZYqdrGQu0v2k3LJtU2T34jzxr0JEkE6FgsRD+
 wBCMkwfXbffRiX/Cwy7FnYXMWOSS1qSQf4/ZM9k8vDOSo+vJpr/Hh5EjK9Cdq7g55gH67yVtc36
 wOdMQWJiTg79KOBcrxUatuMuwzDB+degAweQOLu7PhQIK+Uxn+5DjaKqX3WObkyVovcJIYHsSyo
 /HBmrCrABwfavquDt0GY0VeIvdpRVw6Uf1RC0Ew+11G2XEifdEZj4GMAu39piyVR90JPSmNMUNc
 F5j+dt3ePTd/QX3S12TrYH1Wh3EUlpJcLgAt1QyliLrX+B5QANjIH7FPAHhtoyn2hL5NrIoUcD1
 +RYd94ferwDfT2l84kZCL7/DPOS3UAYn1aCAg+nUXI54gLyMmYCOsVRdw=
X-Received: by 2002:a05:690c:a845:10b0:8b9:210f:87b2 with SMTP id
 00721157ae682-8b9210f8acbmr2117517b3.3.1797946617928; 
 Tue, 22 Dec 2026 05:36:57 -0800 (PST)
X-Received: by 2002:a05:690c:a845:10b0:8b9:210f:87b2 with SMTP id
 00721157ae682-8b9210f8acbmr2117387b3.3.1797946617374; 
 Tue, 22 Dec 2026 05:36:57 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b9226bd983sm1580647b3.40.2026.12.22.05.36.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:36:56 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com, xypron.glpk@gmx.de,
 ilias.apalodimas@linaro.org, balaji.selvanathan@oss.qualcomm.com,
 david@ixit.cz, Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 hehongbo918@gmail.com, kforce@gmail.com, tomaspaukrt@email.cz,
 jbx6244@gmail.com, naveen.osdev@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2 1/3] serial: msm_geni: Skip UART TX and RX when cable
 is disconnected
In-Reply-To: <20261222072543.180047-2-aswin.murugan@oss.qualcomm.com>
References: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
 <20261222072543.180047-2-aswin.murugan@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 08:36:55 -0500
Message-ID: <179794661572.29171.10089670843648005618@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a7cfa cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=Lub046iZnA9qVOsm3AcA:9
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfXx4mIK0MHIUH5
 9wPAzkuejjauuGSQ9+NXIqwvx2QxRg+FC1DLma2nLDNt9zVCeeouiEvHNyWugkIih1GgfY30u3L
 PR6PG7gx9hwMACiq7PzbFeWsecDQjd0=
X-Proofpoint-ORIG-GUID: XeXo9pcO3NSdQOs4uEC3GoPiRzjU4Qun
X-Proofpoint-GUID: XeXo9pcO3NSdQOs4uEC3GoPiRzjU4Qun
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX9QsTCyU0ZoKn
 BzvWI2qwA75mPP5jE89JUEht+0cKpIWb2QPFhVey7MBmkKkPPKJptlcx+LBCV1wrtVRQrudGEKy
 5SsumxVv0h8bDC8/E+2X8DV6wwqYhnYZUiqv9P0x+MZQ/e+sScCs98gAbpy0v/9Ih6D4W3k7RBL
 dKz8md5Wn4gHrq3HmyLK5QqnS80nrm8hgXi+jUVkHGZ56hPKtmz9Xscuc/vpgtr07KWKYCcGa6t
 2kU7bZ0tIXl++KTQ2Wxajhs/QV/ZB1+ymsGqcAgVbts7KdfWmOo42k8eHTkCR5nA2adJM07blwp
 AQsFz2YqjceyK2rpAKihssh/8A4OhdBQQ2gijeKKlJxJspyRNXOq/OmFqO27p6S5MCHPYytSzpQ
 JYvb2NDbYC4Hzzzwu5zFeql3v0S13Akjv3NBQiARBUEEYPsl3C+ehscoYmXKbKChjZYMIF4xi7l
 eJeU5eVsfZCZ4Yms2VA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220037
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Tue, Dec 22, 2026 at 12:55:41PM +0530, Aswin Murugan wrote:

[...]

> +	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT))
> +		priv->cable_connected = qcom_geni_serial_is_cable_connected(priv->base);
> +	else
> +		priv->cable_connected = true;

With plain qcom_defconfig probe returns before this after relocation (the
"Skip re-init" check above), so cable_connected stays false in the new
priv and the console goes silent even with a cable. Can it be set before
that return?

This is also only checked once. If somebody plugs the cable in because the
board sits at the prompt, the console stays dead until a reset. Could
pending() look at the status again while it is disconnected?
