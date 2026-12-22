Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8E7606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RwqioA71;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HIMh0p8g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VutS0Kps
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C52280D80;
	Tue, 22 Dec 2026 07:26:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eCmvycukaVR3; Tue, 22 Dec 2026 07:26:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9051980D9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797924366;
	b=N+hQcI1qrxyh1WdsCCzFovNLed7T5GBmXV/QX6YXF3gANigwtXUy0q/5TI1CKmKj3sAx
	 /pirRzlplZDtjzJYdTCDG113Ny+DY/Ury+EIu933bew3G3KS+xpEUS7TEi5Sy9/zDjwtH
	 w+wWmciGma3GZPUKIfrGRzaHWTYJyruUwLzTfrX0huFPlRmTgYIPVroJUsWOiGU0Getvb
	 uYgwFY71ZYvOQjPXnLT0ceUjzLgeyKYF4eIMagngIO9SjAmkD5Ga+6SjCkzLiDsufy4W9
	 D0th6W0QqAYMFMgNPZzGwsiYth+zvR2tVYQwcCHDm5Sf7hAM8gDeG7wuNlwTQ3EVVlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797924366;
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
	bh=dEGAOd23P+N1JUmdRwvbWcb2Nts0ILdBKqjQmER8Kv8=;
	b=TcbH/4kHAscALgRIfY1AdQpgAzb+QVloitf9FaLazlk6FSG7b+xB9Ehli5nkiyZlR8au
	 FtLdQgglL3t7l5KUF6cZXMCC6/b9kdI0FoU0vO3IoOIQLVm6HNfbF7O4Z/uzyucxT/gJT
	 I/qi0qRZPNHtcu9GQF0vXFsCAdTHE2JKZzbcfxvM8buKMgyFW2I0i3q7huulIaeOxGIKA
	 uuZ0Ui1iFDIzFLzVx58Thf1FLI9wNaCT9gp0PaAYL3JXDn94uch3yG13El5nu7wuhsh9B
	 IOCJJBX3/YjNSchgYY/JNcDCbIPquQ6BjhuVkSFCkD9+zyWSmkwD+ISjQiuWarh0IjA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797924366;
	bh=dEGAOd23P+N1JUmdRwvbWcb2Nts0ILdBKqjQmER8Kv8=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RwqioA71eHyLZJ21Pyd3uRS96Iqnlkxw6dHYnYQFDAHIQAZxQKVWp41V61vbla1C+
	 WC8S0v85D9v1yb8ANAemA8fgx7AMP+odWi95AftcJcIIxJcpI0wieDw9EsixQwdoEb
	 hO8FgFmKXEQWzid8CxWw1LLbSLxKp6u+PTFeFFSkjlxaTB4Q5UjnNGZvY+L2/vehEj
	 iIjhX5X3c16FhmfLFaa7SbdQhlxn/77PJCzBL8YqNoCd4J8Pa5S0kJ1fP5L5/6ohcq
	 r9FtuP4teaweQ6IATZI9UAhQfcT+TB4abLV+381mvlefYUUylcXJyX+uGPfOipZdwF
	 H+EgZzi8Yj0DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9051980D9F;
	Tue, 22 Dec 2026 07:26:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B20311A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 977C44062F
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9sYnE7n83MnD for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:26:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F772405F0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=HIMh0p8g; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=VutS0Kps
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2F772405F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:03 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5UvqO2516164
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=dEGAOd23P+N
 1JUmdRwvbWcb2Nts0ILdBKqjQmER8Kv8=; b=HIMh0p8g8XUPMPo3fN9Vvue4YnI
 blmwb/J3G1CS1rREeB5ZuGJ4PkF0JNnUCF2BmqnjMFZlRJGHquHyn9y3Qvg5JxZ5
 gCKQiUZBsFEfusXlUbFdCD6MXdI57fAmNGc6BMzeYWqwpR/ZZk6vj+58i6BznKan
 oTnRQdJeY6XhqU/hp6SG4IZMVnBKMAZaZ/ZYuVxJPMMfff5nXUmPHGjtKOdWJdQg
 QfD6CEIjWBicIijARNQlilfCoXqtiPP3/w10/rIwUYorXUt+7SEJtQqWtGqcYBzx
 4FMs67nH88q/5jPJlICbMP87bsOoe6i9J3WKoASF5yrrXEFFb+5ZZ+gRgkQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj298kgk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:02 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-139b62317d0so1411816c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797924362; x=1798529162;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dEGAOd23P+N1JUmdRwvbWcb2Nts0ILdBKqjQmER8Kv8=;
 b=VutS0Kps+XMn58GGmr2ix4ew/zVIwUbm4+7IJzgIKWdQAm0xU0Jl/z9EnxxTYCMwsD
 hCQXt3gAVujMgJanJZWI1bznXNQV5ulaPpqKi4DsQTXZHdIW6WhmqE+fwTMA4TZ18Q0K
 GtatBZgPCFOeomUpYxicnxu42bZzu+4TdgpVHUIMECW/PY+yTXHNdIgW1GOB7fu9xPgA
 TI6+R4kq3kjKfuJZ5uG93QQKsK6XfhcwTf37xvJTaTI48s7Ml62frXdxodeoqvB2Xdwz
 wyuUbAmGBhR9QilM32Er7bUzDbmDjVem0xvQuC9kdCGmvk11j9r6lwH0bYsdjq2bofTD
 UsZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797924362; x=1798529162;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dEGAOd23P+N1JUmdRwvbWcb2Nts0ILdBKqjQmER8Kv8=;
 b=u0LLOSQdtU5QUwdSnxXqo52O+lbnGtCUp3g72NuX9bRiE1Zco38eRXItvyAkp+qgOs
 eHM1yJWUfMEtWKE+S1dCnvD+PSZkEop9+h0LKoF7twHxaneNTdoebC+L1Q/osIRmJLSx
 gw89QfmYMC8i9SnDrSspWOtNzfI8fFkQMVHmHHBVA0rXaSd21GZKINRwiqrI7tcs7cwa
 HfDvbj01vOQ7YjWGLfFWNSkO/kSWPGxJk/fbUGBa+KvAK/kbxt/M0wSGBr0HrJ74vGE0
 4DSsS2DGuJTF+SpfZeYl6DsR8uh+fuL0Vr1h47xf6WaIZgorvIV9GWbCwGem0CcYnY0C
 +TZw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhQy6BUhFrVsb50fMG3jHo4BHCoaWWhm3F8PX6bbORJ/2v+URY6vZgERFd0RMWDda3Ic7MAUs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHpyGe6sLrRJ6Losj3JEw1CJIniBIZhaFiDVo9hJCNgb5ObnSpT
 M8n8SZ8xX2e6ZJc31te5oCYS8vDnN4/law5MEb67jBGgRyTfUZsBVsiCc+k+13NwotadZ8EUqPm
 0gKhR+LyxrBxoKXdHWJV2GmpdJA80JaX4ozCjNjweB4CYmTAtO5Ot/m/zvd8VFq5f816NxXc=
X-Gm-Gg: AZFdTZdlOsIq7uO2YMXg49JuSvhZc3ax9w926MReJOrmIUxk3qLMFpWv+PxnkbODuk8
 rVgn12TXRA7AApuLcx64hP8qO6LccTtqvywb9DBqnE1JiTs58PrpIuxY2Lc6trxnGdE/9XRtR4b
 nKduDDpiTEFDqKj/cpqmIW4epmCDx3dztikNc6ouegU/02/KPyEIAG3TSXPKCiJZBo1UW209gg5
 Kjm2DA+i3v+A59IOGo68TZwkPkLxXt6z3iLesWXOTI1Qu6ZooA7V3Nu7SdDOU8eQ48N+ODF7gN2
 /Ud9Kh3VNjkixXK1qHNeSSPHLDgAr/DL03P1pOr9s19d3ZGCMLJ40Okx2WrsqIqDdXqKUUxyL9+
 lCm48vb0tslSMg2UKW0roNvpx7eZx3LE/Kf5HTqgG5syE3kUk57cf0TOvp5lpAa3v3l1WAY/nN6
 fiAMwSsQVG4u+ORnZw9rzcjMzsIjXTlAyzSmhqSXaq1YrdtZL8FOcECw2RYsnw0M6UyRBP8Dd7x
 NeAW08=
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id
 a92af1059eb24-1c9b96c8de0mr1181841c88.32.1797924361664; 
 Mon, 21 Dec 2026 23:26:01 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id
 a92af1059eb24-1c9b96c8de0mr1181816c88.32.1797924361095; 
 Mon, 21 Dec 2026 23:26:01 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm29595925c88.12.2026.12.21.23.25.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 23:26:00 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com, xypron.glpk@gmx.de,
 ilias.apalodimas@linaro.org, balaji.selvanathan@oss.qualcomm.com,
 david@ixit.cz, Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 hehongbo918@gmail.com, kforce@gmail.com, tomaspaukrt@email.cz,
 jbx6244@gmail.com, aswin.murugan@oss.qualcomm.com,
 naveen.osdev@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 1/3] serial: msm_geni: Skip UART TX and RX when cable is
 disconnected
Date: Tue, 22 Dec 2026 12:55:41 +0530
Message-Id: <20261222072543.180047-2-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
References: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX9MNER4XafKeV
 TIlwgs3ImbIrlkAUti7OjZhpKoJ9+9ax+IJWTmG7h4KKmyEoJ2h2vgypn+5XP8sdgGNMKeM/bw8
 GxoNSNql5Dlwh0yWhxsG4Raeyi7POTM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX1psb5h1XdXl4
 TlHwIj55J/u4u+oMMtj3fTHXUlb1uaVmyElQpXyK9LShCc+wUmMIfUsJEdyCZl4LXaAAqs+3Mso
 cSlIR9DubDehdGxOT8HbrAfkPhrllugJYcxuYKwYJNr88DXLMFGTg3K9VPsIZdY4oLXx3EwdLLU
 F9YF+2FnIECzq+pJ8xFJ+FfhZMI3gOb2yJ8S9Nlgcs8xwO8KBJPEQASQtG+PxEbGBSRhWGqhUK4
 WRp1oG2SsWGNp11G0x+mVcMpf24SpGvpTSv8gRHi9J7X2gNEJpu3MGZRg9NM6iw9lLxAoZAZl1y
 veU4EQ1Q5hHaUydW2ovr33XlSts27ghrplCT6mtK7n2pmYwZQfV7deT00RceKPnV9+z8A+bYffp
 KfSwKkqSOJrL8B0RHbplPDHLswWZB8wVCFHGx1S45nt9pJM/GGCqqy52sHCuume8NxxVmyPFm+B
 EsVm+Hqpbh5/ObIv+Lg==
X-Proofpoint-ORIG-GUID: -5cqnt4XKcBICaxi6TnRHVnlA7ImVUMO
X-Proofpoint-GUID: -5cqnt4XKcBICaxi6TnRHVnlA7ImVUMO
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a260a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Gn6GGobs9IrOVEIyyUsA:9 a=vr4QvYf-bLy2KjpDp97w:22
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UART TX serves no purpose without a connected debug cable and adds
unnecessary boot-time overhead. RX operations on an unterminated
line also cause unnecessary polling.

Add MSM_GENI_SERIAL_CABLE_DETECT to detect a persistent RX BREAK
condition. Poll for up to 2 ms to allow valid BREAK detection and
skip UART TX and RX when the cable is disconnected, improving
boot-time KPI.

Normal UART operation is preserved when the cable is connected.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/serial/Kconfig           |  9 +++++
 drivers/serial/serial_msm_geni.c | 66 +++++++++++++++++++++++++++++++-
 2 files changed, 74 insertions(+), 1 deletion(-)

diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
index 9ebc251d891..5f04e875a50 100644
--- a/drivers/serial/Kconfig
+++ b/drivers/serial/Kconfig
@@ -1039,6 +1039,15 @@ config MSM_GENI_SERIAL
 	  Driver works in FIFO mode.
 	  Multiple baudrates supported.
 
+config MSM_GENI_SERIAL_CABLE_DETECT
+	bool "Disable GENI UART TX/RX when no cable/console is connected"
+	depends on MSM_GENI_SERIAL
+	default n
+	help
+	  Detect a UART RX-line BREAK condition, which indicates that no
+	  cable is connected to the debug UART port, and suppress UART TX
+	  and RX.
+
 config MXS_AUART_SERIAL
 	bool "MXS AUART"
 	depends on DM_SERIAL
diff --git a/drivers/serial/serial_msm_geni.c b/drivers/serial/serial_msm_geni.c
index 30dab2c0cb8..d278d606645 100644
--- a/drivers/serial/serial_msm_geni.c
+++ b/drivers/serial/serial_msm_geni.c
@@ -98,6 +98,7 @@ struct msm_serial_data {
 	u32 baud;
 	u32 oversampling;
 	struct clk *se;
+	bool cable_connected;
 };
 
 unsigned long root_freq[] = {7372800,  14745600, 19200000, 29491200,
@@ -298,6 +299,42 @@ static u32 qcom_geni_serial_tx_empty(u64 base)
 	return !readl(base + SE_GENI_TX_FIFO_STATUS);
 }
 
+/*
+ * Long enough to let the UART hardware latch a genuine RX-line BREAK
+ * condition (which requires the line to be held low past a full character
+ * frame) before giving up and assuming the line is idle/connected.
+ */
+#define CABLE_DETECT_TIMEOUT_US	2000
+
+/**
+ * qcom_geni_serial_is_cable_connected() - Check UART RX-line BREAK condition.
+ * @base:	Pointer to the concerned serial engine.
+ *
+ * A serial cable that is not connected leaves the RX line in a state that
+ * the UART hardware reports as a BREAK condition that never ends, i.e.
+ * S_GP_IRQ_2 (RX_BREAK_START) gets set without a following S_GP_IRQ_3
+ * (RX_BREAK_END). This function polls the secondary sequencer IRQ status
+ * for that pattern, since the BREAK condition takes hardware some time to
+ * latch after RX is enabled.
+ *
+ * Return: false, if no cable is connected, true otherwise.
+ */
+static bool qcom_geni_serial_is_cable_connected(u64 base)
+{
+	unsigned long timeout_us = CABLE_DETECT_TIMEOUT_US;
+	u32 s_irq_status;
+
+	while (timeout_us) {
+		s_irq_status = readl(base + SE_GENI_S_IRQ_STATUS);
+		if (s_irq_status & S_GP_IRQ_2_EN)
+			return !!(s_irq_status & S_GP_IRQ_3_EN);
+		udelay(10);
+		timeout_us -= 10;
+	}
+
+	return true;
+}
+
 /**
  * geni_se_setup_s_cmd() - Setup the secondary sequencer
  * @se:		Pointer to the concerned serial engine.
@@ -430,6 +467,10 @@ static int msm_serial_putc(struct udevice *dev, const char ch)
 {
 	struct msm_serial_data *priv = dev_get_priv(dev);
 
+	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT) &&
+	    !priv->cable_connected)
+		return 0;
+
 	writel(DEF_TX_WM, priv->base + SE_GENI_TX_WATERMARK_REG);
 	qcom_geni_serial_setup_tx(priv->base, 1);
 
@@ -451,6 +492,10 @@ static int msm_serial_getc(struct udevice *dev)
 	u32 m_irq_status;
 	u32 s_irq_status;
 
+	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT) &&
+	    !priv->cable_connected)
+		return 0;
+
 	writel(1 << S_OPCODE_SHIFT, priv->base + SE_GENI_S_CMD0);
 
 	qcom_geni_serial_poll_bit(dev, SE_GENI_M_IRQ_STATUS, M_SEC_IRQ_EN,
@@ -474,9 +519,14 @@ static int msm_serial_pending(struct udevice *dev, bool input)
 {
 	struct msm_serial_data *priv = dev_get_priv(dev);
 
-	if (input)
+	if (input) {
+		if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT) &&
+		    !priv->cable_connected)
+			return 0;
+
 		return readl(priv->base + SE_GENI_RX_FIFO_STATUS) &
 			   RX_FIFO_WC_MSK;
+	}
 
 	return readl(priv->base + SE_GENI_TX_FIFO_STATUS) &
 			   TX_FIFO_WC_MSK;
@@ -609,6 +659,11 @@ static int msm_serial_probe(struct udevice *dev)
 	qcom_geni_serial_start_rx(dev);
 	qcom_geni_serial_start_tx(priv->base);
 
+	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT))
+		priv->cable_connected = qcom_geni_serial_is_cable_connected(priv->base);
+	else
+		priv->cable_connected = true;
+
 	return 0;
 }
 
@@ -659,6 +714,8 @@ static struct udevice init_dev = {
 #error Clocks cannot be set at early debug. Change CONFIG_BAUDRATE
 #endif
 
+static bool debug_uart_cable_connected = true;
+
 static inline void _debug_uart_init(void)
 {
 	phys_addr_t base = CONFIG_VAL(DEBUG_UART_BASE);
@@ -667,12 +724,19 @@ static inline void _debug_uart_init(void)
 	writel(DEF_RX_WM, base + SE_GENI_RX_WATERMARK_REG);
 	geni_serial_baud(base, CLK_DIV, CONFIG_BAUDRATE);
 	qcom_geni_serial_start_tx(base);
+
+	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT))
+		debug_uart_cable_connected = qcom_geni_serial_is_cable_connected(base);
 }
 
 static inline void _debug_uart_putc(int ch)
 {
 	phys_addr_t base = CONFIG_VAL(DEBUG_UART_BASE);
 
+	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT) &&
+	    !debug_uart_cable_connected)
+		return;
+
 	writel(DEF_TX_WM, base + SE_GENI_TX_WATERMARK_REG);
 	qcom_geni_serial_setup_tx(base, 1);
 	qcom_geni_serial_poll_bit(&init_dev, SE_GENI_M_IRQ_STATUS,
-- 
2.34.1

