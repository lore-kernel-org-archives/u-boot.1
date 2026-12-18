Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE99606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 05:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G4uzJpwX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MztSvvl8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JW7zaNiM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8916741026;
	Fri, 18 Dec 2026 05:55:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cio7E9-A1vn2; Fri, 18 Dec 2026 05:55:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8593140FC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797573347;
	b=WSaMNE9Av/+icGAAkafyKMPJmkGuZ2rY7wSQhv84jIvKcOKYq7UX52CpXT9i/pFt8R4p
	 21yimmWHE8GJYW0y66pps/+dxsk1hiJ3bckwu3k3W5YWR6E2yyrKTibshpjB+J5nreBT1
	 X7WDCNikTdFMIQKqaeVlTFcvNSA8ux5Oj/tPdRpB4L9edW+hDmIeHBqcHuMp6c8n1NXAn
	 Pfq7jRspuzmdiApWcaTfwOwK+Jpes9D5aQhAA5yEVxD9Z+TTclKP5+Q95gc4WMiaGkJxo
	 kB1KpVEicak7MECw6J2+db13tEMV18nPPyIvugJUWKFQFlueRa4PqJKHI8aqBQwYAVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797573347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yYfhxZnIRYLIl6m0wqIKWsmaoQ+pCyloyJPhcRjdK5A=;
	b=s7fRzeybN2cgjMcEYo3J2kNDRDymOxO4nFhd/VEGeuU+waAnbSqhBe4jhHJJ8wfzPbdX
	 T6SeN2BX+lj8jdyCKHrv62tbpaQ8b0xqRDkjG2h0cfsLBUqsmoTuhH69oHm1dckfKsCch
	 2YBst77tD67kmMInnDTNVBm5VIc2hdRwhjri/M0CUERDYuFRbPijO1BNgxFE/K3mM2yvb
	 HZviZfK2TpoR/Yhi+04Q5bBrKD7F0IQE9t6PMrVaHH0+BlGi0hxnMIYI84hSaLX//rEc4
	 WbsoHzwtv/vmA2sbEQqvAlgBCYH9eiDdcUe4NcWpBdeMeLKKFpB4Qdk1DXqXph1QvwA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797573347;
	bh=yYfhxZnIRYLIl6m0wqIKWsmaoQ+pCyloyJPhcRjdK5A=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=G4uzJpwXcYYE5l2KcRgpbzxrXvxD5/J5fZf3jjlJ9wZmR9yAFFvzVlheg5IE/dGNl
	 SYnrORcKltys4xa4xR7L1Iy+mu4o3NxgklGdHQKJ2h82STjSCj/MsKvMoh9UKgjxvy
	 a9hFJheruj4IF0Oys0t7flTVYGbyB5S51Rc+4r7TnWOlo42DxIAQnhA7X4SQF3+n9C
	 KcUiPOi/wBsWTjTNI3eGiApLSEtIXarVNKYtN41JqrtD6smeISrb9FE/ghx15/5zq7
	 1Y9odY+9AWpQ8LjzuuLTUSCdFT4ilXdurN6JP57bIge10Kzk/nhRDXCZF1Rs+pFQLx
	 N0kT5G40coENg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8593140FC4;
	Fri, 18 Dec 2026 05:55:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 056E4D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DF84D60FA5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tfzZ4123D5Y2 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 05:55:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5714260B56
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=vandhiadevan.karunamoorthy@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=MztSvvl8; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=JW7zaNiM
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5714260B56
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:43 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3bXFD3234046
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=yYfhxZnIRYLIl6m0wqIKWs
 maoQ+pCyloyJPhcRjdK5A=; b=MztSvvl8l+vg+nWESUyGFWYBlXYjn4UNjBfTP6
 slK4OQji2zGCGmFfAiHs0TPfoi7Hhh/jS3ZLDN3ZQCqtAv3ah2rPUymgpYSOIeVy
 tz5NQ3nfTQN/soJQaxYz7h0Zy9wWj52hv56zf4yAWW1Af43x1R/98XVbJD/gxPdG
 ed+vk4rYs0b+WulPdGC5QK9F62D5pN9FMdWNcydsTviChJIcmWQqgK6tPg8KaQTT
 Urv95XjBgI1GqPOhHDLNHi4e8kROYs2g0z2831zKWbppqYvaMObetGPyK9qNnOoT
 wWcEN0mnlw/96E0M2XeiGs8fB3gY8RpxIQFEUZqWmAd6FkJA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u72y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:42 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f56acfa90eso5423365ad.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 21:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797573342; x=1798178142;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yYfhxZnIRYLIl6m0wqIKWsmaoQ+pCyloyJPhcRjdK5A=;
 b=JW7zaNiMsLqpms/l1xzqLLJZC5i7Th8VKhLotAgnhckxaXz2YCT5bcZnu/ZuD75KXp
 +Y7qWoFE0efiAGoIDRBlbardVPVWfRTjT3tryDtFjkapLnCYR5Ym0UxvrT/ryGClnc+G
 O2M8sga9vACgNncmaCjKJLQniQ8vJfayJyd23BzDXVh/+pKMtMp4RTfYtpPtfQAZefot
 oq85bfFGGT7ZisMp61sXczZBQVNx6cs3cvJlL4i+oKHJ27I9iimMQ4kHhT9fi8tF2hiM
 3L5xyiLh0Fe6SNnrA14B04gJzcpYp/hu8wLwKEOvL2bYWEAFWZHGL2I9J7nDHi9nfCqe
 Z5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797573342; x=1798178142;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yYfhxZnIRYLIl6m0wqIKWsmaoQ+pCyloyJPhcRjdK5A=;
 b=UeElnmIgeVNgOnIa95Fk/R4Ozp+jVvWkQP9qjKd5fYuDrjjPGimWtnpa9sxioqlIT+
 OnGTbB56re/ffoJpwrPoJNbN4/rHuKrF3SppaQHpzZ5p51gS2W0KhpTDIJcF56ZKF+h9
 v4/NnXhUOL1sOw/ZWDd3t0bUPWoccTLJT5ftZomQGPOcr1RyZczu+JY3b7VFcCrrWxn0
 Ll875Kc4mXab9g7+F8oL0exkGWLJSl3yZPXGeZIvlwDtQyxiYCMcCh6xFMld78eWOAnv
 4gun49JTF0vxKi85vHWEpy6RgJZSv7Kp5XayOzicgWuK+rzQqD43nN7CXkq5S0OMw5hH
 tStQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF4pEpQhenkr3I2P4SrST4pBIgr18/Tl4UwZGpEJyEna9mcr1z4Gto6iRAt2DN2CAPTpdkDGjg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFee3g+ShcJpekRgd9i6S35FtI15RW2xTbsHqEiLzOV6uTA3gyz
 JczjO0x/DWUBA5XSM/QhuL0jl1W/ESAta/RhczKmhfEXh2o7S//uP8U9B15OzaQhULnzqHEQqC7
 vNyP1vMyxea74xT8Z95P2CFyyaLHK1uCViLDuPs8OBq9l1lzbL8Q1Th5c5WdUzyYsE7Ei0/c=
X-Gm-Gg: AZFdTZf2Qjcwd1URIVquOLrX3vLJKDVA42v0DxX5fcQY4jHL5OaWaX55any2gc0ddE2
 DRbZMQrqSBrwx9D8oWv8O58Qpxkblu0FlVr/cwt74jO9UA3fB+tt83eKp31FhAiFT4VGZDAK4MI
 NwsUQRbQfVgxLoVKwm6hvYHwrR5WxsI/cdoOv2oMpk7/eSPUs1v8aQiagkdiZMvGfL8tuVYBerv
 NXHQLbI9ZjHvqiy08ncRV0qEZQmr3zTXIuoweDcUh2T68Znmy/wtTYIMV5jNFSECfJQ/rBaWOcn
 2Q8v4u3USGq6CzNkXV18gu4B+TlPjEP/PkzIp6Nc2t0S7jXDd35vxYsgwljldxbLuOAPkdOqWQr
 fLxBeUML+GavFb1Jm5DL1YnAUHuWw5SeSz3E97x9xJ5afk3zFG8wuPkCS+6YpGiD5/ctqquuaJH
 fnpOgfESVgWACU1RwUAjxHkR9l2EAoPthgv6yASsb/spVnwrtdbqc8bcIIi0nsnQ63AkL7aI2W/
 eU2Zav5ivA86kc7jMijHpH0tNo=
X-Received: by 2002:a17:903:3884:b0:2ed:3057:4f79 with SMTP id
 d9443c01a7336-2f548b6a8b8mr35189015ad.20.1797573342063; 
 Thu, 17 Dec 2026 21:55:42 -0800 (PST)
X-Received: by 2002:a17:903:3884:b0:2ed:3057:4f79 with SMTP id
 d9443c01a7336-2f548b6a8b8mr35188745ad.20.1797573341495; 
 Thu, 17 Dec 2026 21:55:41 -0800 (PST)
Received: from hu-vkarunam-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a59c3esm87496785ad.35.2026.12.17.21.55.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 21:55:41 -0800 (PST)
From: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Subject: [PATCH 0/3] qcom: ipq9574: boot from eMMC with standard boot
Date: Fri, 18 Dec 2026 11:25:35 +0530
Message-Id: <20261218-ipq9574-mmc-bootstd-v1-0-c19a0aea5136@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANfKJGsC/yXMTQ6CMBBA4auQWTtJW39Qr2JcdMogQwKFTiUkh
 Ltbdfkt3ttAOQkr3KsNEi+iEscCe6ggdH58MUpTDM64i3XGokzz7VyfcBgCUoxZc4NHNmTIX7l
 uCUo5JW5l/V0fz7/1TT2H/F3Bvn8Ahs7+zncAAAA=
X-Change-ID: 20261201-ipq9574-mmc-bootstd-3e0b0ba8e7fb
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797573337; l=2173;
 i=vandhiadevan.karunamoorthy@oss.qualcomm.com; s=20260817;
 h=from:subject:message-id; bh=YfB629ApMk855UEKpK+gQ5Fwy3sR2kBAg9HcaRHz5Sg=;
 b=nmNehVOIL42uIo/hmnweiPDdEPEwqHVW/Hx9Z3MOj/kt3C8wBSTdPJDp/0Yp9VYHKAFIsHd2z
 LGRdSofMv5HBUZbSof5n90RCFg/ACZQayyPNt+3SU5QbX0R+tdZBTaa
X-Developer-Key: i=vandhiadevan.karunamoorthy@oss.qualcomm.com; a=ed25519;
 pk=2EVV7DmKqYX4wxSlXPB5QBt44JjomLlz/wTW2AL4H6I=
X-Proofpoint-ORIG-GUID: YrWugzCej6P-_APrHwH9hrXe5Pr8okhX
X-Proofpoint-GUID: YrWugzCej6P-_APrHwH9hrXe5Pr8okhX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX8MornEGKAGEl
 zvdK53gy8upahXwjWgGC7igGA+rM8WwDx8DmCn6bwyt/YYH0ei7ILrzHVQmr7ZX2WVuFsBLP0u5
 yoD4oTdxIhdDohpej5Nz0JC8SBEkY5hV5l5JbTjSWrF4lLI659bjUe0iru6HYdnH8OuH1U0BhZV
 ItRgpHHri/7DPAeRD9ZsdZDoYY+E3aX7SAwp3gydu7cWfF0J9tv0YCdBGNNiaAvhMeGPsEwG/Ok
 YdMMe1f2aYcaPPtFQ6JPtONQPXfjC+ECjm+j0S2CFKwEoCCBfZb0Dws6QWuwTcwFAFa9O+aqokV
 W+86zc6OPgbHHXV4WEi67S+OXS+NO8au1gVXm2viP9liQQanxcwOIl+Sdr4Pf7fG8g6R5okqMO4
 KIiiFbmPczRuBcZnSnoPpe0Yyvkj7g9Iu6X5W+binNdFATsDALLDmApJXvckSiVbHYHEQjhGH+g
 vHjUxXgscQQhH/df7Lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX2uZrhgGP/DCq
 Ih8LfhAnO272im325f86iH/PPNjp2tSwi7mhiENNyY8nT9jM4liZEX0k6z59s0FYY4T4oKVXkhb
 VUTSxH10/S8nIgPNwogo8yV6OOAzQSU=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24cade cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cN0SDI0A-q1AfLSqhOAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180023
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

Bring qcom_ipq9574_mmc_defconfig in line with qcom_defconfig, which
already boots through standard boot: keep the environment out of the GPT
area and enable standard boot, so that a bootable GPT partition holding
an extlinux.conf or a boot.scr is found by scanning the device. Unlike
qcom_defconfig, this defconfig has no EFI loader, so the script and
extlinux boot methods are used.

Patch 1 moves the environment to the 0:APPSBLENV partition.
Patch 2 enables BOOTSTD_FULL.
Patch 3 documents the eMMC layout these patches expect.

The GPT is expected to have a 0:APPSBLENV partition for the environment
and a FAT partition flagged bootable that holds a boot.scr or an
extlinux/extlinux.conf together with the kernel image. Standard boot
scans the bootable partitions, so the partition names are not fixed; the
script then selects the root filesystem, for example with
root=PARTUUID=... on the kernel command line.

The series was boot tested on an IPQ9574 RDP433 board with eMMC using a
configuration with additional options enabled. The environment was
loaded from 0:APPSBLENV, bootflow found the bootable FAT partition, ran
its boot.scr, and the kernel FIT booted to the root filesystem. The
defconfig as modified by these patches was only build tested.

Based on current main. Independent of the devicetree selection patch for
this defconfig, posted earlier:
https://lore.kernel.org/u-boot/20261127-ipq-emmc-v1-1-091bd9e53665@oss.qualcomm.com/

Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
---
Vandhiadevan Karunamoorthy (3):
      qcom: ipq9574: keep the environment in the APPSBLENV partition
      qcom: ipq9574: enable standard boot in the eMMC defconfig
      doc: qcom: rdp: describe booting from eMMC

 configs/qcom_ipq9574_mmc_defconfig |  6 +++---
 doc/board/qualcomm/rdp.rst         | 27 +++++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 3 deletions(-)
---
base-commit: 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86
change-id: 20261201-ipq9574-mmc-bootstd-3e0b0ba8e7fb

Best regards,
--  
Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>

