Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54951606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 06:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xb17Dly3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZA0lg6dx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8J4uD6S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD53C8572B;
	Thu,  3 Dec 2026 06:23:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lf_ai8twNErq; Thu,  3 Dec 2026 06:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D91D18569E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796279038;
	b=H9x9AY+Td8amjjWpqB09XsknbOrEp64IkKRH3D+h5EyeKlQuJkfZsWDV2RU2OuM2Uc6q
	 fmUZlpsMph9jcgF5NnGKrGeR22rjqAq+UrwXzTSxSLOufnNcqZre+0YgXZCbsjtp6yalY
	 F0WudASsmUMeoe27okj4A9vx4KeiGpufjCZs9tmD89sX/q9KxNRQxVgigRoIiq5xtu0l4
	 zUoMwWets6C1qFKV8WwLZ8v+YBqe3J2NotIl60RTPbJ9dRQuN+qptJc2yPURSPHK9twpM
	 cLe2C52hxGfIoF1kV/5Hr4TqVo4/hyGP1Y7L/vzFNQgbBjUwa6aDom8dcN3xXQZuAAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796279038;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QbaTJ1LSvVK5GujpUGDBpGIBCDYpXkocYrDaSn+EFvc=;
	b=Oe7dYAw2OTlR5NDbDYjveZScjSQR1IMISVtR4pTfeq3fHTIcaj10zxJsKPFn+SAj+tqF
	 nogo7+r7xSISZqsz0v6x0zh4XBhr6uLQeC8fNG6SwXfzXp5G6cdrwnwT2dkTZv3P8sap/
	 ICID6hj2p4Yh1MyQ/jgpCxUE8OJqQYAfMC/jwGrpaD3r+B0mhQ22LYjuNRkXhfiAwH+1R
	 dpq3+0x4crzyOJ/r+GVsYU9mr+cTqmyBvyBH7pUJa+Gd7KxCHZ+Aqp2XUbP5Tpm6wkTq6
	 Eh+UQrHmAJ2MC5HNXlfm8ZQ/k72w2cBkThGevV2/CoKwX4XTpAqaNt+ZBsTMvI2VRZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796279038;
	bh=QbaTJ1LSvVK5GujpUGDBpGIBCDYpXkocYrDaSn+EFvc=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xb17Dly3tW7jj+mkrqlI9CMhwPWjUwkkWZ+rynbFzwk6XzfcDKyjNU/YChfMAAzif
	 prxPHUw1rIOWO4rratLldtwuRR2wNpHL/+gTd/ywHbZ5sypRmxY0sF9Sdyj/OpMUhq
	 6JHuspNooSrhGjxzvPSoCpp8YnUdi05kGBg/n/AaHaSt0Ez9z/TnEeqUeStpU+vVO2
	 OAKNl5IThI58Jme2Qdb+LlroYYm5ShylTYH+TLAqNA6CYWgE36nmIsKO0AuL8VUySE
	 U9FrQhDd7LFZ/gyx3QsULlt84C/x/zBew4AzmpqM4yjA1nvS7mJIxDaE2A4trtndFN
	 Pp4ADiIBKFkwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D91D18569E;
	Thu,  3 Dec 2026 06:23:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C392158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 720A840A50
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3uUINrnoyZmW for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 06:23:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C5B2440A51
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
 header.b=ZA0lg6dx; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=P8J4uD6S
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C5B2440A51
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:53 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3365tx2190956
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 06:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=QbaTJ1LSvVK5GujpUGDBpG
 IBCDYpXkocYrDaSn+EFvc=; b=ZA0lg6dxuoQxHLEj/WHn5uCbExRIT6/zGv3QlJ
 X7Vb7/P7+O95VxlgXXGFQqkLoMHF4Yk1FyY0wiT2MLA1jG1QV6jIvNjgo3JaW2PI
 97X+QvkmAa+xBQj4pJl9UubBVuPExrI1yTQ1HoVB1RCEHmyXYviZbt5v15MsRZX0
 81KiGirIexKaR7rYb8aiYqqy9cdIuMH+k3+LPJv5qNeoU5fhEfCiOUzjv1UnfBzZ
 YKWiHJiGNGRbkqtlvKJwakudgdIoDK0iAv0HBJ1bBV0uorwgNptWGz6reGYUh8Xy
 eN65+azWUUuV9u0zsl7wjqhjBee1+BT5dea5dDqUZtm8Mnhw==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbm1e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 06:23:52 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id
 956f58d0204a3-67bec5d62ebso21946107d50.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 22:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796279032; x=1796883832;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QbaTJ1LSvVK5GujpUGDBpGIBCDYpXkocYrDaSn+EFvc=;
 b=P8J4uD6SqzyOgaNCV5ReHJW/ONOHP3eTQr6iSRSG+UXxpg4Mkql+0FpD7Dkha98bvz
 xWM47WLZjnb+3NY0XJqRwA9XTXzNxIKnSC/C34HYwskeycJfJ2Ft7v6xMa8+mv0lWiL+
 9YxbAZlR2Z4UF823NZFGlMt9LMwHmm+u0Zv++g9c115XPitDkCqud5OIVRMfo3uDCFwg
 AjVzHQ+P8eNy3R/NpuNpz2xY8ngoWdwc7ZtO727ss6d3B0dMFBmQq16XKD3F1iLeJOhE
 Fhe88lQJeDM+WUg0q5hWjWT7xr1ImaEPiNn0mIyuVfsiC157PkbLo3whMghgChCyB9vK
 s9Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796279032; x=1796883832;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QbaTJ1LSvVK5GujpUGDBpGIBCDYpXkocYrDaSn+EFvc=;
 b=Vh40dm4Qs2nYxJKHvu/pNyHLVaxQ54K/AjyT33eZrxobXOb5i5l7mQzkGFITZvd+xe
 ADhw9nGVd2KsYpGc8diFopWicixSp3kOlUdZ0Gbz3MT6RK32kQP/rsV/y4JjdRZ1hMGj
 aL6SiKiyhQvc+biqyyrrLkEVoav1CSYMHCjTFGDw/gFFZSEpAQo8Gx45mxrSCym5Aop4
 g8I7wD9UGHbyrqdHIZQzkMj/9lAsKR0wnxN3I0wBbGf6LwFgJYJcc8Ji3uBISMzcNNX0
 uOgmLmZHRxHYkll/xCJOR5QfndEqlN+YERSZPvuqg6P8YlaPawt9pm75Ub2LPPOPz40y
 +MqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFx+veXRta0reVWNI7fBqPMHceza4cg6X+ZmlY5Y0Z0sVBbK2PESjIq9PEpD+M5kITn6hjklAg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z812cVz+fg3TbJmuYRTvSaqZNUik26cf1HQnk+JfjgiKV/1G26V
 28PaWjcj4RQZTxCWUzrb/g8+ROfbMPcSUi/p6szpHZadwIBS2zh5FQFtpujE7aPdYiQBziRy57C
 loWeOpjLdi7MkwB72mG/88Vp4o9b/vKnap9xZ8IGj7Jm6UHDv3x8jH959SN7SY1/Ti0Uxv5I=
X-Gm-Gg: AZFdTZcxgipx50+kGooaccA9+0ZxPhKAtTh+7IPOKIdp6fwe7gbgBTm4ggpUTJLYDT6
 biKDKFz6ZlD0S+BpoTIU6XqT4F9Nu5UlO8o+WTg2Ax8qM7CVkqha2hRHNbW3oWg0TpOdXJPEea0
 aEtVzXT8VARyfIvUNnbF04Rh0wSZHE9JKfnqzkkg4hi0jJyUlL1FD97QmkRKVBaUb3+/xNjbuIN
 eYK3nWdKPFbrJyuhSM8oOq7IE+wfguQvbiLlEbROF1QtdbVYVzU/Fl6dI3NCX24ndLcYnpLI/iE
 81FDaOUFjx5LQ7lhLnU2kIVeX487TcSNq5mVvuZTFTNhyZpXA76n7OZrOneZQa5xy3S8PXkiiNN
 vBbL1+DG1NZ6EuysWjjo7wtomENpZBmqsABsAVKSErxs3Bf3fgTS6e4Hqbgl+KbNpVlGx83EgU1
 JPYsLC28XIvfkstHFenDOOe3vze7g1hj1f/s44wHvrH2Wd
X-Received: by 2002:a05:690e:408a:b0:679:a183:27f2 with SMTP id
 956f58d0204a3-67df42ba9c4mr25325013d50.7.1796279032252; 
 Wed, 02 Dec 2026 22:23:52 -0800 (PST)
X-Received: by 2002:a05:690e:408a:b0:679:a183:27f2 with SMTP id
 956f58d0204a3-67df42ba9c4mr25325001d50.7.1796279031825; 
 Wed, 02 Dec 2026 22:23:51 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3378f59sm18391790d50.14.2026.12.02.22.23.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:23:51 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH v3 0/3] qcom: add support for the Arduino VENTUNO Q (QCS8275)
Date: Thu, 03 Dec 2026 01:23:49 -0500
Message-Id: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPUKEWsC/33NTQ6CMBAF4KuQri0ZSmnAlfcwLvozSo20QqHRE
 O5uwY0L4maSl7z53kwCDhYDOWYzGTDaYL1LoTxkRLfS3ZBakzJhwAQ0jNPOO6k9jejGyXnaU1E
 CcFNVdWMUSW/PAa/2tZHnyzeHSd1Rj6uzNlobRj+8t81YrL0/fCwoUNaAEpKbAjScfAh5P8mH9
 l2Xp0PWlch+nXrHYckBBC50zThTuOMsy/IBmgzbHREBAAA=
X-Change-ID: 20260924-monaco-ventuno-q-63004d5589db
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Pavan Kondeti <pavan.kondeti@oss.qualcomm.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfXxv6Z3Ms0HMDm
 RbSrg4zLPnlAw0FswGI9cU0cNPCn4mxxe83lER0AOlsxKJyOt+5Ty8KTBHp9574XABQIDyhBf4a
 zwc4ZXih8PbLEUJrlQXkDPwFBj29xlk=
X-Proofpoint-GUID: GxA3VH-KVs-sNVhwiSicF94qDr9_wsWX
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b110af8 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6jbKIeu7AAAA:8 a=bC-a23v3AAAA:8
 a=rmlbOKZudE9JneuhupIA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=-0VUF4iAjVmhXKmeMUOz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: GxA3VH-KVs-sNVhwiSicF94qDr9_wsWX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfX0FxE7CoYyGhM
 053lNY88t2qaL/1hTrAHabiW57ZvERTLg7aloLud+A864dCWI7b/Zve+aM1JdJlBU2nsqDe79SH
 rGwCdr25aqtd4q5bMoMiT7j6TXwDfzGrNkV5W30bbNMe1MlI3T4JSYzo+jQBKHk/5VCVMkAZbJy
 u5ain4LWuBVRGuGDhiDENhHRLGyGpSBgo9l+NASgG+yBSg3LUymUfPYOcywIkpeX6emx1RI9Hqi
 +J1/UjzZCCbJzbsqdHX2BkL2opNwdFlgdQNDClDBd9XRAs5XWNCtara3CQCidSWRI230JWoitPu
 CJZ6FPA40AiyjqEDWu7n7olV3ZjkSjOAZXf42DbWPRTp9dTlbR2vsYR86Uobn/Tv80d8Icajv6R
 xHE94YGJ/j9KpmUoDXIYYtMB5uLexbrZV+VFuunKISnODNGe6MKuGsYU63CeWotS/mPT4+kxxvK
 WQL7bOJnexNoUEzxi6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030025
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Arduino VENTUNO Q (QCS8275), with U-Boot as BL33 after the
TF-A and OP-TEE ports, both upstream.

The firmware carve-outs come from the Linux DT. Until the dts/upstream
sync picks up [0], applied to the Qualcomm tree as [1], U-Boot reports
them to the OS as RAM.

checkpatch's C errors on boot_cpu_boot0.h are false positives: it is
assembly included from start.S, like msm8916_boot0.h.

Snagboot [2] adds a hook to the same boot0.h chain; whichever series
lands second makes the two exclusive.

Tested on qcom for-next: all eight cores at EL2, KVM, OP-TEE and
memtester pass, as posted and with [0] picked into dts/upstream. With
a DT lacking [0], the same kernel takes an SError on a SAIL page [3].

[0] https://lore.kernel.org/r/20261024-monaco-fw-carveouts-v1-1-1cd68aedf46d@oss.qualcomm.com
[1] https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git/commit/?id=2c2e63aeda49
[2] https://lore.kernel.org/r/20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com
[3] https://lava.infra.foundries.io/scheduler/job/655795

Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Changes in v3:
- Rebased on main; the QCS8300 pinctrl and RPMh clock series is merged.
- Dropped the memory map from monaco-arduino-monza-u-boot.dtsi: RAM
  comes from SMEM, the carve-outs from the Linux DT [0].
- BOOT0_QCOM_BOOT_CPU selects ENABLE_ARM_SOC_BOOT0_HOOK; the board
  fragment no longer sets it.
- Dropped the comment in tfa-optee.config (Balaji's R-b kept).
- Folded the documentation and MAINTAINERS patch into the board patch.
- Link to v2: https://patch.msgid.link/20260928-monaco-ventuno-q-v2-0-0e046c8242be@oss.qualcomm.com

---
Tyler Baker (3):
      board: qualcomm: tfa-optee: enable the OP-TEE library
      mach-snapdragon: allow selecting the boot CPU
      board: qualcomm: add Arduino VENTUNO Q support

 arch/arm/mach-snapdragon/Kconfig                   | 21 +++++++++++
 arch/arm/mach-snapdragon/include/mach/boot0.h      |  2 +
 .../mach-snapdragon/include/mach/boot_cpu_boot0.h  | 30 +++++++++++++++
 board/qualcomm/MAINTAINERS                         |  6 +++
 board/qualcomm/arduino-ventuno-q.config            |  4 ++
 board/qualcomm/tfa-optee.config                    |  1 +
 doc/board/qualcomm/index.rst                       |  1 +
 doc/board/qualcomm/ventuno-q.rst                   | 43 ++++++++++++++++++++++
 8 files changed, 108 insertions(+)
---
base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
change-id: 20260924-monaco-ventuno-q-63004d5589db

Best regards,
--  
Tyler Baker <tyler.baker@oss.qualcomm.com>

