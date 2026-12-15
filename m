Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB60606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a5tKr7Cp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NwhfPxo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNG0ly8p
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 197D360B8B;
	Tue, 15 Dec 2026 13:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WOHjzLtA2I_x; Tue, 15 Dec 2026 13:19:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFE9060897
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340759;
	b=pWEtMj9pVN85MB6WpswgnlXtWOFoTUcUzIyHk/ABKN06lfgp6wGg9/oIzuNq3RBRXOtV
	 8Py2fnmIo4criEHJdh1HNANSp9fDbhssN8tTHxrla323serwwZDZ8SvNcnN42MYVx3D7a
	 7CTMsc9wNGrJyyagmyP1bpr5tIhsPXK2HSTxhquyPYlvSIOY9SXwasBkwshkZlGUZwvsC
	 r+OQQDCLhWrmInzgXQjkF7N3gQXDtcqirx723J0mGjsZRyL1crwOD8YQxCVTvK9R52Pfg
	 6ewfV3XCjYwNF/gOwhrrgxwN00k8aJKDHShFRstH/L8pBpzf+gDgkZnNxlGFCoiuDNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
	b=lb6QV4p3GnCllsaBGRJ2eNgzUCy/T6eW3+l8xeCaX5eBnDXVnQxGgUH/gCjX61DblF7y
	 edVJvsvg2Ovs8xD0Fo8xIHqxyhoC9T0mKdq2VRrQHgT6d0IfzAl+d3hsaidhPbEem9M07
	 OizzgcPC/OLwH/Shv5IY+6Z6TX3XRN2Rq3714q/ctb0kCYXHe7zIGFyY2wlJd/2JNI0s6
	 J8+owlEHYmKzMrGfUaZ6DariPIpDNw7U46cBLWYA+7Nuq7tqAE1i9+n6SzgqWnONKRkDb
	 DMy8U/g8oVZNY0R7cxqJfwx7xFvGhh08R+T3DY3StzM+DjgMrkTcqtxcY/Iad7IJf2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340759;
	bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a5tKr7Cp9aAisBxqyNmndSmkT1vsW6svrYtz9tBd8aHozUZQgIku4jiojPAfoFGfO
	 rTN9led+DSFtxRJqfELA1sXcFOwBfxzT9KwR6cqTpGYMXewyHjuR0ff1/9z/sXe//i
	 uM3/+ZWlJravu5Ia6b9pCl/Agim1X+7l+3U21j8EJySB/NXAmU1bTRGXpLle/C3hrq
	 nHY/qJg13ERl72O7iGn6C+BqjFzWNHDgLpGa++cND1CgiuwP3gGnEx71UBEZSg1i+j
	 39S/arOQGjU8gRnTk7AXBAfpSbJC5vWeU2gBzIim2oGp2FUMpQUDTyDsLXTLOp32yt
	 eG0S8PdxIujqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFE9060897;
	Tue, 15 Dec 2026 13:19:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 47797111
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 38E62400AC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y1OX4_RjEkbU for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:22:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5CA134005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=NwhfPxo6; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=LNG0ly8p
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5CA134005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:50 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GfsL1867857
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=; b=NwhfPxo6bhq7F92n
 MlQzyjPo9ypsMiS8MJrrXmdtc8dTr0wfPOCHyPw0/KYLcAKrbopa7Lc0jsHMYmEp
 X805XK+AXIk6rrIhefxkcaBsTJNhOJdNqjXvrxqiYCASyDgBjAjBFxzGo0rbAIs8
 +LOk0T6zwAhTDZKxeJ83elFU7yOKq3217XtS+yAhz7awwx366kE2xHjHQfNwj5X8
 fBjC7Blb6Rt5ZDpXCEzfA/aPubHEz6VG/Ix991h7L+7qBk4KoS9qoeZ8T24yFw6x
 7U30e+5ulbJpl7wNGRJ2atGXdckLJIFSMT0Ecjlom00vjLaCin/1tSAzNPc9FgWq
 wPByFQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcm7m1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:50 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e798e36558so326581b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797315769; x=1797920569;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
 b=LNG0ly8prF1+AuRTxtcd+FSSCUUa6w1U80p0lU/5w3xDJULV/yhsecSWg+nDC49vVn
 6Q+/DLsF51fggWjJSn9USe5yEJ5CNJakxs/1gmLYjMpSpNYob0rY/PFMElvAdrT2gshR
 KYprVF09rHgjgRDcLe0iwx7jZM0KYBk3B8j+n3Qxv6H3ANIe91Ov1CuCDroNyDrG5TEX
 Rs4hFFuKjXkBC9mbh0J8caCm+EeEwKPECS/D7s1POjs9M4f1R8Rb/A6YjJcQ+UkUGg1v
 4yIflHRwJd6sb8c/P0AUSGLu8/5Kis+QOufxj2+1Dtzw3eiVRV1oNzbkIMfVp0XlW90V
 JJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315769; x=1797920569;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
 b=O9LAM5zEGNG0KMpGKOKSKvTsrVagPLV3e+bG/mQrFyHJ3oJ920PsDam5o16+/tM1aq
 LgGpKkzx/irUaSi9/GGXv8LSRoR5mAdvkZzB4i9WXmwoNrY8uKvuUtwWGck8HN7Lnfum
 359JV0QfSHGD5FDJtsACKpriKPb+Ma2RV4O6bdZsZUpgSjPuYw7oqDiUIEusO/P1M+Qz
 d8Tj1U0NXx5kLDV0iT7jgqOKzYjL49iJ47+HpFRHnEAZru44gI8TwOTmGaQA0hVR9Gf6
 NX8VWOJKk/wbczirLceRmtRkd/0q1XzFf+riiTu+ftJ0DSlW+egdCucN/nxjGjSyTj4J
 o1dQ==
X-Gm-Message-State: AB4q+uH+td554YQbV9U0YX70tEedG8kFHPXFz2EXRktoi6V5DDUIg6yc
 8xmyZ1gGDPvD4/mFZu9W0cw0a3axwoKKoFkgZHm+q9hou7rv+Dx0QqSvgW5Zbck+NhT/jGplu4Q
 5Njj0DzhKyg7WGV1fXvFDmYaCiqvY9W2ik6AW5e3pIKPO79o03urVniJRRneNZdLJi6Z86/Q=
X-Gm-Gg: AZFdTZce8Q9sYXaKNbJbxtBqdxqLWYH5EmwiVxCj5DEd9wR63OHogp1QGIFhsV1Zdjs
 seGvYT9um5f2jUoDzNWXXpcIu7wVjiqg+UKiWcStWmh7/3FjFNCBh7COm8ys803gY+evsgDgC14
 b5SJ8sOsmH5eAWqvYwD5DbRT0nq0WhcPmy3KBq03U/IVABM8Qoq0AFjQWs6ulkYy7ntQvB7gUrC
 PYWRNtO7658BcE/+fG7tsre5iLzs3RPGf8l/o4JJJGVF74UijL9lpyaGy6j4C+WTfL/lrXOtTMm
 hg9bxEI0sYzFq50VBwSr3gXKQ8Eym7yqRMIO8iJy5XiANY3JbPtas8LGOuKo++3qj2aOAcS8xKT
 +/8nnJWuvMdqlFUznKYRqIGzzK1bxD3DNB0w4gCQ2gnC6iCFs+n7FMWxKQwstCWSw7ErVeSlu6S
 WQ+0lzjZiQB21+jAfxiRAQzoLlh77hKjzXL2X7MKVM63m1mGEPQ82oCmlv1jyJyURUY06A7b/tb
 WB6
X-Received: by 2002:a05:6a00:ad82:b0:8e1:e0f2:4f5c with SMTP id
 d2e1a72fcca58-8ef3dc0d89bmr833514b3a.20.1797315769178; 
 Mon, 14 Dec 2026 22:22:49 -0800 (PST)
X-Received: by 2002:a05:6a00:ad82:b0:8e1:e0f2:4f5c with SMTP id
 d2e1a72fcca58-8ef3dc0d89bmr833501b3a.20.1797315768648; 
 Mon, 14 Dec 2026 22:22:48 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm844034b3a.21.2026.12.14.22.22.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:22:48 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:11 +0530
Subject: [PATCH v6 2/6] ufs: qcom: add SPL_UFS_QCOM Kconfig and SPL build
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-spl_ufs-v6-2-4059f4af7bfc@oss.qualcomm.com>
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 David Lechner <dlechner@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>,
 Julien Masson <jmasson@baylibre.com>,
 =?utf-8?q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315740; l=2259;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=UR5MrufEL7dvY7b3/62FFeVoXzA+itzeNImeRVErJ9I=;
 b=KMKsK5vLRmS255p4xHslaPY7VYp+jm+PLZjTna4l+bkv1xuQ+1jCiFNSrelrngWiblvaW1qqh
 AtxRsao+BfkBSlu4AP+UQ+4lEbLkjiPGB8m8vF6rh+cyxZ/RuK2hwpI
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: FYBk1ui-o1O7VU8i92B-VWmSGi09SyHF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX/PcNxKvLJSWj
 0ugv5TWqpHi0PNIiJ8jz99O6bro7lGzvfqdxnTQG6PsXXXtDDiJP6czewfrulGtpq63JIrCBn8V
 pekDBbGVta1B1z2BrPhE6B/9nw5ZaASFQgyJV7w65iMT1/tBDThJQ0PmBtEXPoiEVf8STjtrT3q
 IBUaAAxXIalk58Kc8hqMSkrWygUDuhRbc7q2CuOuyQOybFnV0bouSzeSPYclU3sCIMlsD1dQxuG
 u1jyhEtCeI5G96hF05rInf+fbbaxQucVJ5IdHaYFRjSRkqC+7/UoZvAuejzHY/OfxVffs3GehXG
 vOfDTRrsMQp6C+UQz0DRaIMbrsnMvwFia5L3CKFDZPS2YiSeX+61QPxAaYmGALiER3m9jYMc9Rn
 XsLBzfCpAlyAHRwQ8ooOHOEuOqX3oVVQIrZCAJ2ZQoFiG4Rzxwi7a2suRajt4dlmoGs/HoZn22M
 xpQchCK/hv2CXYqVwPg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20dcba cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=082DYYkcEjj4LLQWbG4A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: FYBk1ui-o1O7VU8i92B-VWmSGi09SyHF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX8UhiebVFo3vR
 28XQHxUxUgC+dWqVLo+x6dm+ASKUzQlwvAe1dgzfTxIZTtQr+x5ncngdnQxPZdkM8xOW235ewBL
 l6QkdDsf4oVFdT2eqELmI2Wq4MDg3oA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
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

Add a new SPL_UFS_QCOM Kconfig option to allow the Qualcomm UFS
host controller driver to be built for SPL on Snapdragon platforms.

Switch the ufs-qcom.o Makefile rule to use the $(PHASE_) prefix
macro so that the correct config symbol (UFS_QCOM/SPL_UFS_QCOM) is
selected automatically depending on whether SPL or U-Boot proper is
being compiled.

Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- Keep only the ufs-qcom.o $(PHASE_) switch here; the ufs-uclass.o
  switch moved to the first commit in the series
- Drop the stray trailing blank line in drivers/ufs/Makefile

Changes in v3:
- No changes in v3
---
 drivers/ufs/Kconfig  | 8 ++++++++
 drivers/ufs/Makefile | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index 2616d3804f0..f0fb0d2e5fe 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -55,6 +55,14 @@ config UFS_QCOM
 	  This selects the platform driver for the UFS host
 	  controller present on Qualcomm Snapdragon SoCs.
 
+config SPL_UFS_QCOM
+	bool "Qualcomm Host Controller driver for UFS in SPL"
+	depends on SPL_UFS && ARCH_SNAPDRAGON
+	help
+	  This selects the platform driver for the UFS host controller
+	  present on Qualcomm Snapdragon SoCs for use in SPL. Enable this
+	  to use UFS as a boot device in SPL on Qualcomm platforms.
+
 config UFS_RENESAS
 	bool "Renesas R-Car S4 UFS Controller support"
 	depends on UFS
diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index c2744e32b96..8e7835eca88 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -8,7 +8,7 @@ obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
 obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
 obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
 obj-$(CONFIG_UFS_PCI) += ufs-pci.o
-obj-$(CONFIG_UFS_QCOM) += ufs-qcom.o
+obj-$(CONFIG_$(PHASE_)UFS_QCOM) += ufs-qcom.o
 obj-$(CONFIG_UFS_RENESAS) += ufs-renesas.o
 obj-$(CONFIG_UFS_RENESAS_GEN5) += ufs-renesas-rcar-gen5.o
 obj-$(CONFIG_UFS_ROCKCHIP) += ufs-rockchip.o

-- 
2.34.1

