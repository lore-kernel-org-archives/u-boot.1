Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE4F606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HGZbc2jH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZLO7bO/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5Cx6OHU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FF8E810F7;
	Sat,  5 Dec 2026 15:58:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZNb_U3Okhqrx; Sat,  5 Dec 2026 15:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9E336810AC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486294;
	b=bDwdVAn6azQtUvDp5oz6140jrqmBF1/rkTN5W+/MaP4qzY4c/m+32g8WnNvndmxpbV6h
	 3vsPbWC0d4LadL8gPs1Rosk9Y8tAk4GXZJRDb1h5i8IHkam0W6gB5L1RDqro46JARIhZZ
	 QDNNInFhBMuFNxkJdeLiFoH1qWVYeep3lTPvldLk8n/oFsrMrm55lQ3ATkjD9MONWvhec
	 Me4f2VlwxAy2GsXL0YLyOaFtLhZC2aflUm8bboouvP4fCnyarxUOhT2obLQ8QWXh70fHW
	 tEsPizc1GVgGqdzipM0rlKs6CLMkoBMizP7wwpxDwDNRd8r7tkCyjLpw4a7Z38O4cVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
	b=PyIguHAHF4aQRSbKaPtr3ZvCoEtzWnXGyhWf1gazggfc3i+/2TsSz5m8t3slhOcPB8FX
	 xRSxb9ssZv07dlYHZRqoEJQZqeQTjwjhlTV8Ku451sHcyFTGbDD90sP8Y3/EDEDRHvlRG
	 rz6T1ulwda2GqAfGQHsETc+E8hhPwJ4z+A032Q7aQFeKsyrJCXQg1jfezTbshfgR2nslz
	 KkEAqVSMppNtng/aLO+hDy70KNAY9ZBZgXa7/KJ+LU8fT04nstkTFqjgGlJQkoUA2MUyc
	 3W+rxX3V+TwnEfHUyFvo/e3+/ZVv+hcS7mFhVWPFzkDQoZBszkActd9rwgHCrI1w3DQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486294;
	bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HGZbc2jHTtVRcArwd1e4ec2feYfpaOLGNmrP6VxH+itapwSHHOnQT0XbGcMjlW9OS
	 EB3IIu5VuyzDWRP2u4qyLF/Grgg4vwyKV5FIZBzUWGstn1mC5cs7kwZ1JL15tmUCIC
	 KMvQKrfUbhpGBI21Srs7aOoQgXfYpiN59wltPXj3eY4OsAy0P9mCtIVV13A8sgy7UJ
	 FF+hr5mfrbTJJGttj/9xo1tJWwHTzPHGdKihrEm3dwAvgu84P2AnVtxy/J6C0qkemJ
	 kozYADNh0LobMDaS4v3oFTeMxL6eVhzOTLE52fxmZI2zlF7Gz4FkhSVyJfk3Zlrbb7
	 eWf3yjoP1LIjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9E336810AC;
	Sat,  5 Dec 2026 15:58:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DB522C7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5F411400AB
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BYZNf_XzLQcD for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 11:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CCFB0400A7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=NZLO7bO/; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=S5Cx6OHU
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CCFB0400A7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:11 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5968Xr1028886
 for <u-boot@lists.u-boot-project.org>; Sat, 5 Dec 2026 11:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=; b=NZLO7bO/sVOS5ajG
 aA+jXYgBQ1KeV3c34UmTe0otCmrkrXaTXorll8SQ+IlGBOYRsm8Bd/L7J3GB4zO+
 TXPRlQ0h1/mOkP4alTii2nb2btXRblpPmx+KYETDuRRgifjX6qoGgHoyE59R6gbf
 +Pp3Gm3mZKvdn8OoWN3SkWslE6K9phsKqG9TxS+NJJmAUWow0xdDYAVnwYFsSry9
 aeWjFP5QaVBH0b7k2gbn6/oX2tz08XWcrHjsXpYv8i4ErmcOuTmxQ9DxwQrMhonD
 IetM0atPXdeJZb5SvIJLf1TonNNccNdlJ+QAsJXKXS4jTB96kAJ6R8mCDnw8dRV7
 JfwmpA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtgs4f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 11:31:09 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5b37993ecso7462341c88.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 03:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796470269; x=1797075069;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
 b=S5Cx6OHUGQjaU7on+MurQXLGdRla1sOqP9nOt2yWUmAEpkGxsQUKgYR17bAkO/8WX/
 56N03gLNMbWsGHhskul2VhxjQbxpisE+KDFCssjz1815+YYIBlIsxZnh2cT0xetfr6q3
 +puYxtmi8b6GuNHHO1+7519lpTkg796yA3bGyM/6q2RKp3+Lh9KwDKwjsHf92g8VbMyB
 tOjhgMn2TzboEIetmf3E4tfSMN4hJjlWiuVMovQxdnCqiCR/um6uejR9AKhetyzR0Omd
 HJ8dEmeq9ZgPYlEb+JAV8PrXo2AyLoWoG6q7YpWa+YVZgV0Qcal40nvQV8g6q2jTfteH
 jblw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470269; x=1797075069;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BRKqA7tBASpcOtWw5PaAZ6L8yJx4G6GhFo7UZieXPAY=;
 b=2h5HVaYBbtITI+ISP9YzBUlX6kjGuqd2okm3j+Z0HKt0e8tmjzNHUoHYX60sq/pZRZ
 RC+rBvGHvYhv1PPy4vqM6wCSvtfzYobf811NegKEXqfxWSxkcYdOKQlea7/cqtCycCsX
 MpF0nEUWOqzZ6ug2mQW+mxFRutyb61dbcLxuFm3R8iCzO0Nl6C+TcJOITKAuOlVJs4Q7
 FvUDG+2BwZkC1GSraRGiQrm9imX13cIQm+8+7V4JyoE0kxslCum3PZw8ckKzWic1B9NF
 JuPQL4N4AdAN37oWDmEtX5P5Sfkhu2t9vdMRhc4XjzLioiNmtB93JVg1mlSMrjhnivEY
 qXVg==
X-Gm-Message-State: APuU4Z/RLA6f3rHFSTafhipjFLoX/u0G+MZEeWHi3n1Pw2QOL1sga9Xp
 aso1Cto70xmjl4SmcO3hEy3xRswpIxEVIogahK3e8U9SjA4Dcd2vsJSi/3U5K6+yO4OBcRGhTqr
 5UOu9+bjNeFM1vxwsn2n6WdRuhurcYuAR7vRvzCFu5L9LQZfKMEs7IYD4Y5ipQx4eNM5O7b0=
X-Gm-Gg: AZFdTZdIBCfqsStPnhCs9OJWi9u6NQbBbQAcHgOCU3qE07+grmrB8eK/IkOQ2aKZxao
 8ECPco+saXW/nGCNIDW1pZL3wr2RsLYIzxwS0GTscwpbDIx5ArREYmYAlQEnWfGxDLCeuZvSiit
 LeHc/LPfpydzG3e74fj01nq9tLrKw4W/6gIjCxkstnJICIVjyYh10bgxPF2DHkWjcrMhzLzHyt2
 8TD2tqmGmmmOuuk9vcWG6/ZxihQvfGXV89Y5U5ZDdZalKSY0/ZQNcMVrJui0e0l0WoakLEKGTwo
 oss+wqV0jLHS290/NPj6+/47YooMOo8W9u5mO+HPA/0FADDmL6mg27Hqqztf/FH56PL9pIbv8dW
 U2kYfEbqAh7ad4Jx79Q70czbcRQbiAs1nVaIci1/1Pvr5Exf7m4/B05ZMOjQP5Q7wg+j3+p6LBn
 ewua7uHnYvAawvYs7Qfmk0izFin81uqnysjgf1gz0GvKaoCzK+u4UG1+kHDoFm28PUoMiPP5mo2
 ASVbw==
X-Received: by 2002:a05:701a:845d:10b0:1b5:31db:cc3e with SMTP id
 a92af1059eb24-1b5d70c0a06mr4780674c88.11.1796470268828; 
 Sat, 05 Dec 2026 03:31:08 -0800 (PST)
X-Received: by 2002:a05:701a:845d:10b0:1b5:31db:cc3e with SMTP id
 a92af1059eb24-1b5d70c0a06mr4780602c88.11.1796470268021; 
 Sat, 05 Dec 2026 03:31:08 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm16224179c88.14.2026.12.05.03.30.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:31:07 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 17:00:36 +0530
Subject: [PATCH v5 2/6] ufs: qcom: add SPL_UFS_QCOM Kconfig and SPL build
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-spl_ufs-v5-2-307188d68995@oss.qualcomm.com>
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
In-Reply-To: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796470239; l=2259;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=UR5MrufEL7dvY7b3/62FFeVoXzA+itzeNImeRVErJ9I=;
 b=w6hq+Xluf9gIxphhFuJQvwhEwzbAWIu4lWC1BNRgUf3D3PXXNxUzrGD8g+vHdfFcJWYZFtvc0
 BmxwfiiuuUhAPqyp5otn9Y7Vn+ED+25JLwobE3FxFAUG14KFN+XKDvB
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX8XLoIiLllCrL
 DfyBv/yxGQQxYpalTlDfnRNlbkQ9ugv9Uq4vwsBCsxx9X+zjGvlydLT35ecyVAoiO4740dtSoOw
 JlVqxFXHWK0P8BR2EbWX6Ln2k5oqjPDrItK4AHBVlv5nWNDFpDir4G/CXSEPda9iCjaQWkxnO4A
 4xQ4FIXb8qbNjRCqdFqcIu+7+FCkij8Z6FjZKZhAriCEcTrrSVwsdW/9BRMn6J4eT8BN3o+86no
 ytpLCs18DH2wyP/aAAoF37d6VbuPOY8Bbxi48GGEsRXtxk2bPZ+f2t/qBrAQe1ddbKlzlRAnmxC
 Oyzuu1x99JcTb9ahJjvCFtxEeIvdR/JB1/DAr3A8s4DvRVzjFL9zK2R3ln/WxqfsGt4DoVJasj3
 6kVQ8CGHC9ExFVx1MKJe2vL/zT/Sft3vuQVIb4a0XEFBO4JfMvGzcUrXd40GdPQv2WNv5Bh0BC4
 uIign02NGJ3HM+VrBgw==
X-Proofpoint-GUID: F3RMay3qlHeQUkQ4b2-KjjV97VHsKX9U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX7nNA0CygYb1Q
 CkJFqFyV7tSwCoQn9dTSD1VdfF2S9SW2Dq4roa4hUScb8eHUnwyEa4oVmVWjcBTZM2CmKzyr8+2
 RXpPB5ZTyhwlWSw1bQRp3ygOACQaz3o=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b13f5fd cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=082DYYkcEjj4LLQWbG4A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: F3RMay3qlHeQUkQ4b2-KjjV97VHsKX9U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050045
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:09 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

