Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF11606A327
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 16:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sA1cWlhe;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MtpOwNnB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilOJQ2tW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 577844096D;
	Wed,  2 Dec 2026 16:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rlOlXWZDIh2m; Wed,  2 Dec 2026 16:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 01DD840669
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796230412;
	b=jGjm1s6Qg3nMTRTS+LgIsjw2DhHyx1PHEyHrxBX/wkp17MwlLpwq1KxAXqn2R4NhvDjH
	 ngQ1qAEdQUDDza6CsdUEzc4qsh9usjyRCgnzG0+VWhUAcZpAUs22k2lqJcaOCdnJ5zS3q
	 sljTURpZ2bvGpE4OqOe2Y4F6er9XIb3PR1k3rOHv7ZDfVpxIviU0DzVcrnNYxFQSS6H5F
	 /ed3288pK6kB7ObTpB6XxKfS44QIhvUZZAFmPSPn+6AstCKDsAukKdzGd+odroWFj0DfH
	 lW+1lCJWkzrAcSzuud0xw5MW767A+z8JbNM3RBifekTYmcdJfJbIAZ+Zh4znNgPnLnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bJBv2YcpECOafiHnmOhVD0Jyh17osm89+bPU5Zot+ok=;
	b=EdVnHXmCgPUGbj5HuX/Ej42tjLyzPdFEEbb+KoCCrVMVAj36CDT6sn58UzcRU+7CVx9p
	 t0hcIp2dR4oK91eS5nX7cY7aSCZvaseEABIoxg7tZvPaoVuq8aNCvz+1hElBAzyKGEU21
	 LdormPL/41X7kCcAhkDjLE9IH2PCfv4HJoA+kFtmerBRJ4mRkBwQ/rqV8hoH77Px9olNQ
	 EZYLIx+g9p8ikdpy7MPe92+HAmvjl675PwGwG3vthYRozlHjnMmTqBxfIXZq9jz9JP1db
	 XxRVa6zXvD96EVdMuZv2vetKKe/Eev+qZ2tNVPIR2OHklDKpx2Bsk+MiJlaNZ7ba28A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796230412;
	bh=bJBv2YcpECOafiHnmOhVD0Jyh17osm89+bPU5Zot+ok=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sA1cWlheWNy/5H83vx8dpMmyq5WF9GIhOEHFLaqDyfGLkwcqNwN7XjfJzuXfBfWxT
	 LMoHdTPVB9T0TJUChm13Hscq5XwhVCaeLB+8YwepH9kSruTYQr06ynjgAZo12HMsrH
	 NK5fLQ1iMo4DeEBsurnwFdPfib+WEbL1/iKt5riS7bXgbIxOCgMz/3CelZyIYgKskg
	 1Oul7bwI2JDdaHTex3p1RkP4mzP4sJTxir7OlFeJXtGoJXVIiXra+4oN57FM1hX+ND
	 IOd5IIF/vI8VkWEWN4icviyMYNyKn8ID9pynmlqf89H2h1v7M3QLy4M7oaidphSPH4
	 V1Ru4IaNitmcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 01DD840669;
	Wed,  2 Dec 2026 16:53:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9621A2E4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:53:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 93BED60828
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:53:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YcWp_Ax2bC1k for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 16:53:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 97B53607EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=MtpOwNnB; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ilOJQ2tW
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 97B53607EA
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:53:27 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2Gpd4X365980
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 16:53:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=bJBv2YcpECOafiHnmOhVD0
 Jyh17osm89+bPU5Zot+ok=; b=MtpOwNnBEhDQhDd+hpsiUCgkyqftP+fVLsO7+/
 8JqE/qmYAHP23nuFGKnBZMjjzU7hOzSIv3kCL7rVbVaUNJYlhDK7Tf/aWldGTCrD
 9A07hJLv8eVRsqQbuLFrnUG0Zmdoj6HmOifJ/45HBed//+Pw/MXUpwdy2y2plos3
 Rem/x0jgxWo2fpjn3HbdtYT9AQvAcCcZKUVr9KVac6dn1g0LgB7xyPVoZBO3D8vj
 5FNMF4MAKPMbwcNYPX17yLQii0RIii65cet3w2e0SOX+CeeuIkTtkJarKkpgcZP6
 LBmE+fXXvYXDMRJPZpBFOLD6M0R3I7bMfek23IK3ooolZTwg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1n8a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 16:53:26 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3869accaac2so15629eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 08:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796230406; x=1796835206;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bJBv2YcpECOafiHnmOhVD0Jyh17osm89+bPU5Zot+ok=;
 b=ilOJQ2tWb6MX/D9kq+DgWRtsQtZhcff98CbEkjE0u8veRQITOj/olMmCGdzbwK1Ayp
 pTAm0UXRS18Jf+BmT5m4RnaU2i3dVa0+o8/qTrvZZM4qnh3eFEKMpKbtXD5ZZ0dMcAZn
 mJy+hx1Bl7YVB/wS/InQcezdKco0uR8vTRpgtuBRVm6/MgsO1HehgdGAs06sKbm+WUKs
 3ZhM2XNig+UsJc9lLLzNYR5dwGTR3RaWzANef6HgYD4xBTw3YRI9p7RT6KrgwqdlwGdw
 CHQauQvBhGEpPy6rs6+sHD69RFSnrTlCkpi4NXYEJiYsWjI/+XMAkZ4foN6LpWCc1sQT
 tPAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796230406; x=1796835206;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bJBv2YcpECOafiHnmOhVD0Jyh17osm89+bPU5Zot+ok=;
 b=rDZk6nnaVCba5stndVmBTwY6wk2ePef6pBHncNZQuXuX+ArDTBotCHTsRbZcAnmOvM
 hZWUwui1JSJWy1tDq/EybSrnNpFHaC5rL6A4rg2s3f0zeUGrKK4LJWXTItwMvMk4iDGs
 uNFPrqVz4rah6NUp4qlx8W2SebMyHM/Uje6xHUstxkYWHBFpGuWAydhd1fcIwAgUn/kd
 kWRZ4W61makEoOU24LxIzd3YpjHD5GhS/2+CrTgnPba8BhwARrEEqzeDGB00wMIibGRU
 utePPxPJW94EF+FZfsAgVTcQ8LlIbn8ioAgHmEiE8XgI37HuJGr7LoubKhi+PK4StFq2
 O7Fw==
X-Forwarded-Encrypted: i=1;
 AL+hErGvTKEErgumCkEk9WMif0ZBV/Ly4v1EgTOpVgvyp8iau9s3tUfEtezZnYO37Mkal74bKx+tmuI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8EoNAFJBbwbHRcODzpxCigqajCKd7SkYRbp0NMhsNziJtQse/F
 KVYMdTOMRA8HeJNJrjJpzL58T95RjykhckBXEme8mE3jO37QfJy+YV+eWyCc9jkiBX3Y66j31tW
 whL+GUHo0tuxEcOMUDph6CG0PU0k/9JlMi9s+o5V/Pxs9Ts0eM/2kKUq53dJDGl0sLOm79J3dpI
 Zm/OQ=
X-Gm-Gg: AZFdTZdCtfbzaHg5cK7eaiovIR/pJJ145gcd+tp6muavpruagIsFm6BzpZcEYy3V/ze
 ifnAoFD1AjwHnIOXGiaMWhVVDDT9XpD/xXa7OuDIm2Xi8rY9vMflZHuWJP7aTikjVYRcMQw0AnQ
 jVvZontoGmsPaD73yfzOP10iPnKHdsuklRizKcablyWH7Keo8qP9+yaW5PbGo01fgKq+7z7rfNu
 BMBuzPrhOJ8y0bmacFF/FF6bGUPWOao8IXrWFJhF4e0jpQ9WxfKY8oMswNjdo/2vF9Kf+FMkjiB
 5C9rWwAI+oqobfLZUfacuRZvu+VKMCUGDdeSEBrOgGrt0MtX8vjijegNPeyFltmtY0QdyFas5ny
 MT3o/uJLqoglXAkF2GPkblAsrL60hgAHwLgzBBt2GWpJUYQ7qscMoWzfQq2LZvVok2nql2vQhi7
 y4nCN1vreyxn6wAdquOXlXCYOZPA40NUNTTDe7Cf+f5VJlI6WqkG1t5LLJ9YzNJo6iQ8qigNI7J
 bSM+w==
X-Received: by 2002:a05:7301:a0b:b0:386:a416:6c91 with SMTP id
 5a478bee46e88-386a4166fdemr34694079eec.20.1796230405434; 
 Wed, 02 Dec 2026 08:53:25 -0800 (PST)
X-Received: by 2002:a05:7301:a0b:b0:386:a416:6c91 with SMTP id
 5a478bee46e88-386a4166fdemr34694050eec.20.1796230404915; 
 Wed, 02 Dec 2026 08:53:24 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672ce402sm113235879eec.16.2026.12.02.08.53.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 08:53:24 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 22:23:19 +0530
Subject: [PATCH v2] misc: qcom_geni: load the QUP firmware when a SE is
 probed early
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-qcom-geni-lazy-fw-v2-1-76e6359fbb76@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAP5MEGsC/32NSw6CMBRFt0Le2EdalAYcuQ/DoPQDLwEKraJIu
 ncrC3Byk3NzPzsE48kEuGY7eLNSIDclKE4ZqF5OnUHSiaFgheCcC1yUG7EzE+EgPxvaF9pLVUp
 1ZkwrAak3e2PpfWzem8Q9hYfz23Gx8p/7b23lyLGsVVtXtWil1jcXQr485ZCiY54EmhjjF80E6
 di5AAAA
X-Change-ID: 20261116-qcom-geni-lazy-fw-f485ac300dc6
To: Sumit Garg <sumit.garg@kernel.org>,
 Casey Connolly <casey.connolly@linaro.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230401; l=7127;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=5SyVmZMSkAPI60z7FmKgY+FCCaDigVY5o+FLb9yxrqM=;
 b=1ADoPG1X5mEYxMO08sAg+Q1GHMDnVOCOw0gKZvGuFvfQZm1qMgilP3hKcyQLloo1/nGbjZWaQ
 d6oJfMcrOBjD/lJhL2paO9tyUjWA2DeEPyIhJZm2bMPIstJ2FQPTESJ
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b104d06 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mn_OigbhZVg0glmjD1YA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: jNTzBMaMpaHaBrnQGYj2V66Un5LyiTFb
X-Proofpoint-ORIG-GUID: jNTzBMaMpaHaBrnQGYj2V66Un5LyiTFb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfX9NXsmDvP1/dt
 QDbp3xNbATxbMI9b3a1zl+RtwGTp+r0LtEM3JayyYvAjVWm4zp1EDxc7CZfd2oIJlTQ9Q1IoWgS
 Ogz1d+DWDE8IIjpKeu5OsuS/5giF+7I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfX1tlRrSzDE7En
 TlQXEN6w+dJE3+rUOKG73Zls8WbbnDxHFDlOC1WAQXsV7fj3tdvLJJIGeoq5pb6cBoiEXNuQvSg
 x7bdauUlFno7/FcDKcsbmE0JjHXSNMX8ZkPFM8TKx3JChJ7sthKp/hsY34A8Hn1dT/ph4fEmkTf
 PuyuYbIiqEH+XuCK+iptabQYha+lFdFMkNo7jGbYFZblYvE6mi1c1DwNX8cdvRW8HwnZ/Yzzhsx
 VZ+rfn+FdY9bWGm/ij/i+r/CWgTZ083wMK1mK1wkfDEYsku3BjNLzIrT6ohn5I2sI5HVcLnCWPC
 FdJhsYFrzIkByy4vt2c6fxpQJZUsnoaLq/QJLRrfyoCoiyXMuUkkI1MEatD1UpPYrHwUTRnh6iS
 AUpZcp8zwk6G4FZhYxVPrfdUMSyfYbf3/9CrtiStUIobQML/O7tBAwUUsZz3ZddvTKR7TCsv2IS
 HRmt46COjY0x954U/cw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020067
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_geni_fw_initialise() reads the QUP firmware from storage at
EVT_LAST_STAGE_INIT and sets it as the private data of each GENI
wrapper. A SE probed before that, (for example initr_net does an
I2C probe to read MAC address from EEPROM via I2C), finds no firmware
and qcom_geni_load_firmware() dereferences the NULL pointer.

Move the partition read into qcom_geni_get_fw(). It reads the
partition on the first call and returns the same buffer on later
calls. Call it from qcom_geni_load_firmware() when the wrapper has no
firmware yet, so a SE probed early loads the firmware itself.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v2:
- find_qupfw_part(): iterate block devices without auto-probing and
  skip those behind a GENI SE that has no firmware yet.
- Link to v1: https://lore.kernel.org/r/20261116-qcom-geni-lazy-fw-v1-1-59cb9896badd@oss.qualcomm.com
---
 drivers/misc/qcom_geni.c | 133 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 102 insertions(+), 31 deletions(-)

diff --git a/drivers/misc/qcom_geni.c b/drivers/misc/qcom_geni.c
index f3133f85885..896bbef5eba 100644
--- a/drivers/misc/qcom_geni.c
+++ b/drivers/misc/qcom_geni.c
@@ -39,6 +39,7 @@ struct geni_se_plat {
 };
 
 static int qcom_geni_fw_initialise(void);
+static int qcom_geni_get_fw(struct geni_se_plat *plat, void **fwp);
 
 /**
  * geni_enable_interrupts() Enable interrupts.
@@ -419,6 +420,14 @@ int qcom_geni_load_firmware(phys_addr_t qup_base,
 
 	/* The firmware blob is the private data of the GENI wrapper (parent) */
 	fw = dev_get_priv(dev->parent);
+	if (!fw) {
+		ret = qcom_geni_get_fw(dev_get_plat(dev->parent), &fw);
+		if (ret) {
+			dev_err(dev, "QUP firmware not available\n");
+			return ret;
+		}
+		dev_set_priv(dev->parent, fw);
+	}
 
 	if (IS_ELF(*(Elf32_Ehdr *)fw)) {
 		ret = read_elf(&rsc, fw, &hdr);
@@ -478,24 +487,59 @@ static int geni_se_of_to_plat(struct udevice *dev)
 
 #define QUPFW_PART_TYPE_GUID "21d1219f-2ed1-4ab4-930a-41a16ae75f7f"
 
+/*
+ * Return true if @dev sits behind a GENI SE that has no firmware yet.
+ * Probing it probes that SE, which may be the very SE that is waiting for this firmware.
+ */
+static bool is_behind_unloaded_geni_se(struct udevice *dev)
+{
+	struct udevice *se;
+	fdt_addr_t base;
+	u32 proto;
+
+	for (se = dev->parent; se && se->parent; se = se->parent) {
+		if (se->parent->driver != DM_DRIVER_GET(geni_se_qup))
+			continue;
+
+		base = dev_read_addr(se);
+		if (base == FDT_ADDR_T_NONE)
+			return true;
+
+		proto = readl(base + GENI_FW_REVISION_RO);
+		proto &= FW_REV_PROTOCOL_MSK;
+		proto >>= FW_REV_PROTOCOL_SHFT;
+
+		return proto == GENI_SE_INVALID_PROTO;
+	}
+
+	return false;
+}
+
 static int find_qupfw_part(struct udevice **blk_dev, struct disk_partition *part_info)
 {
 	struct blk_desc *desc;
+	struct udevice *dev;
+	struct uclass *uc;
 	int ret, partnum;
 
-	uclass_foreach_dev_probe(UCLASS_BLK, *blk_dev) {
-		if (device_get_uclass_id(*blk_dev) != UCLASS_BLK)
+	uclass_id_foreach_dev(UCLASS_BLK, dev, uc) {
+		if (is_behind_unloaded_geni_se(dev))
 			continue;
 
-		desc = dev_get_uclass_plat(*blk_dev);
+		if (device_probe(dev))
+			continue;
+
+		desc = dev_get_uclass_plat(dev);
 		if (!desc || desc->part_type == PART_TYPE_UNKNOWN)
 			continue;
 		for (partnum = 1;; partnum++) {
 			ret = part_get_info(desc, partnum, part_info);
 			if (ret)
 				break;
-			if (!strcmp(part_info->type_guid, QUPFW_PART_TYPE_GUID))
+			if (!strcmp(part_info->type_guid, QUPFW_PART_TYPE_GUID)) {
+				*blk_dev = dev;
 				return 0;
+			}
 		}
 	}
 
@@ -545,45 +589,32 @@ static int probe_children_load_firmware(struct udevice *dev)
 
 #define MAX_FW_BUF_SIZE (128 * 1024)
 
+static void *qup_fw_buf;
+
 /*
- * Load firmware for QCOM GENI peripherals from the dedicated partition on storage and bind/probe
- * all the peripheral devices that need firmware to be loaded.
+ * Get the firmware for the GENI SEs. It is read from the dedicated partition on storage on the
+ * first call and the same buffer is returned to all GENI SE wrappers after that.
  */
-static int qcom_geni_fw_initialise(void)
+static int qcom_geni_get_fw(struct geni_se_plat *plat, void **fwp)
 {
-	debug("Loading firmware for QCOM GENI SE\n");
-	struct udevice *geni_wrapper, *blk_dev;
+	struct udevice *blk_dev;
 	struct disk_partition part_info;
-	int ret;
 	void *fw_buf;
-	size_t fw_size = MAX_FW_BUF_SIZE;
-	struct geni_se_plat *plat;
+	size_t fw_size;
+	int ret;
 
-	/* Find the first GENI SE wrapper that needs fw loading */
-	for (uclass_first_device(UCLASS_MISC, &geni_wrapper);
-	     geni_wrapper;
-	     uclass_next_device(&geni_wrapper)) {
-		if (device_get_uclass_id(geni_wrapper) == UCLASS_MISC &&
-		    !strcmp(geni_wrapper->driver->name, "geni-se-qup")) {
-			plat = dev_get_plat(geni_wrapper);
-			if (plat->need_firmware_load)
-				break;
-		}
-	}
-	if (!geni_wrapper) {
-		pr_err("GENI SE wrapper not found\n");
-		return 0;
-	}
+	if (qup_fw_buf)
+		goto done;
 
 	if (plat->is_mini_core) {
-		fw_buf = qup_mini_cores;
-		goto mini_core;
+		qup_fw_buf = qup_mini_cores;
+		goto done;
 	}
 
 	ret = find_qupfw_part(&blk_dev, &part_info);
 	if (ret) {
 		pr_err("QUP firmware partition not found\n");
-		return 0;
+		return -ENOENT;
 	}
 
 	if (part_info.size * part_info.blksz > MAX_FW_BUF_SIZE) {
@@ -603,10 +634,50 @@ static int qcom_geni_fw_initialise(void)
 	if (ret < 0) {
 		pr_err("Failed to read firmware from partition\n");
 		free(fw_buf);
+		return -EIO;
+	}
+
+	qup_fw_buf = fw_buf;
+done:
+	*fwp = qup_fw_buf;
+
+	return 0;
+}
+
+/*
+ * Load firmware for QCOM GENI peripherals from the dedicated partition on storage and bind/probe
+ * all the peripheral devices that need firmware to be loaded.
+ */
+static int qcom_geni_fw_initialise(void)
+{
+	debug("Loading firmware for QCOM GENI SE\n");
+	struct udevice *geni_wrapper;
+	int ret;
+	void *fw_buf;
+	struct geni_se_plat *plat;
+
+	/* Find the first GENI SE wrapper that needs fw loading */
+	for (uclass_first_device(UCLASS_MISC, &geni_wrapper);
+	     geni_wrapper;
+	     uclass_next_device(&geni_wrapper)) {
+		if (device_get_uclass_id(geni_wrapper) == UCLASS_MISC &&
+		    !strcmp(geni_wrapper->driver->name, "geni-se-qup")) {
+			plat = dev_get_plat(geni_wrapper);
+			if (plat->need_firmware_load)
+				break;
+		}
+	}
+	if (!geni_wrapper) {
+		pr_err("GENI SE wrapper not found\n");
 		return 0;
 	}
 
-mini_core:
+	ret = qcom_geni_get_fw(plat, &fw_buf);
+	if (ret == -ENOENT || ret == -EIO)
+		return 0;
+	if (ret)
+		return ret;
+
 	/*
 	 * OK! Firmware is loaded, now bind and probe remaining children. They will attempt to load
 	 * firmware during probe. Do this for each GENI SE wrapper that needs firmware loading.

---
base-commit: 6487c50b8a40f2668ab98a892b9300ad5c181f38
change-id: 20261116-qcom-geni-lazy-fw-f485ac300dc6

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

