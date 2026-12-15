Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E8E606A32D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JtHSdTXr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ph4BmJ3w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PFj0mkYz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30B8080F41;
	Tue, 15 Dec 2026 13:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jPZEjWBeOvn8; Tue, 15 Dec 2026 13:19:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A423280F4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340755;
	b=h7KykQWjVCtk4FZU1LcH/0vY6u4hxamMzVATeikGtC0TXfkPSyCQO6xL1+va9VIQr54q
	 y3KNlb5RQgCidgne0pehDZ7kmLz8ZACrfN07/eN2Ovpiv2azD41Ux/yi+Zl0RdnhsHg05
	 Pf5yVcOzKMa98Lut/vTI01g5E8/ANrjfVYpp4oOjlRJMFYlXZHX7N6K//qOP9TLWJRJMZ
	 tOTszZ9CZJVsevAYyo85fQd8d2OI1UHoufIZF8wttJ+DlK+7UtgMZsWCgVNEhuSnqxSDc
	 9PhOJ3+GdQuSoAI0ETiBYLixHCYP1UsTROGfP6lHAtuEzX5fiYnXQAG0IV5FTNBOB+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5CUrUKKbwhubYRbUI1oS0qGkCaf95dZeKzaW+MvWI20=;
	b=iFZsJe/4hn4e9y9vfLbMvYNLFzsUyGMfL4JT4Dxf1m279AcofnN9UDF/09qf3VFQdLwz
	 np7z5IVAqAyWKc+K/UWSx4zkTPtr/MKxP5oZ83zuES0Aq7Xk5tW318NsFp9uey1O+OX2Z
	 NRO9RGNIG9/rtfo0yossWZv4uows6QJTmrRXDMWSKyqtXTBH43iO1OpoDLE3SzYobymUH
	 udEojpNe2+EKjBjgMWdFEJED21u9YOT/5T/j40nnEY9njO0U3O0NqNKn753B+2kh9t4RF
	 FMCCAn5qx+YcE7+Lr9qxrNPYPrb5pkTiAtbZ7bQjScfy2xNfNRe3uWsgGEbOtm8bcEg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340755;
	bh=5CUrUKKbwhubYRbUI1oS0qGkCaf95dZeKzaW+MvWI20=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JtHSdTXr11/5Y+84pUOcc8v4YpUHwdfrXRSL21eSDUHCGHetWXhjyjG+38htnti1A
	 Ky6hR9Weo/OddOPGtwve+dXiqqRB0NG8fdjb3TXNHA7wdrRTn+0EFZ6/N7OMzUZPQf
	 C+Klaijsd07uaLqLAxmaXS8zDFKZmEXBLd+2h/ysmQaAw/HDJjjBhKz+W5j6snUS6D
	 nbWdVp/iJC4ns2YYtzSD6Md1Ah7A21w5LY/9GkkyGyuNuS1Z+R24lTtzYk07jct3S/
	 iMYmDfQs2sDm/q6vlc9IqQYn2H/AwFG3axb5QQSTBAN01zpTMEgHX43Qh7mIwcTHL/
	 pHp3M6iGYHhUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A423280F4D;
	Tue, 15 Dec 2026 13:19:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 12BE4D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED0504062A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kiqw-RkJml-p for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:22:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BAADB405C4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ph4BmJ3w; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=PFj0mkYz
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BAADB405C4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:41 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GKhI4125905
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5CUrUKKbwhubYRbUI1oS0qGkCaf95dZeKzaW+MvWI20=; b=ph4BmJ3weuf56J/R
 VheyiYcmKm2vxhsiW6ujoz8Mq0Zm5ttcCK8Fvn3lFeSwiwH4v0vNPQsZF3uuxI7m
 KWWPdaH5WxYtbyeCqENxKKYReaGEQIlMrklCIp8xHcomqEPI3ujLupNRkicuzz+C
 AJQy9UYWNfcbkkARNJKGy9B5tlJPyYp/iJJjXjR9FwJttrqyYLQ8RcaXW2C69gIU
 /Z1yqufMlTh3LWKn+9vNaw7bZZetfr7V1WDPuNG+kBVXJlka25ghXqX/4aEPFO0w
 82GV060R4Mcf/4tULlML3vw5fG5JfJ0LVySthybv8Zi7+YFKgoS/qWlBjz3KUlW5
 QVpOZA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf145a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:40 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-cc7361c62b9so288991a12.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797315760; x=1797920560;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5CUrUKKbwhubYRbUI1oS0qGkCaf95dZeKzaW+MvWI20=;
 b=PFj0mkYzKmzg1Nf0gRBcTl4pgwduPGMmStnFAVGCD3RN1NWIIIv1uus9L7M3tXk1eJ
 lQY++FOyrxislRXwrNa9L0AaB319p6L0U54UDtnl1SkGJJGL48RaMWJByjdzBAshgGBI
 6D/UHFMMM3uW+ugiPUV1lB8kafTZDqHZ20BdXJa4WhQPOPPOyhSeWv05+9egIDgfiVG7
 J1Asu5kCYG6Qkx5OG8BsebtKgyq4IqGNjb351HXVLUEHxy0g6ODpxZj557kfRwidlQAE
 YNUYkOppNzF/Sgi3ndqjLi5Ktfn/cdbEsY2Bg/owLPnAClvRzhxW2w6CCeE1BcL9B9Ql
 nvBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315760; x=1797920560;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5CUrUKKbwhubYRbUI1oS0qGkCaf95dZeKzaW+MvWI20=;
 b=lTFSjayJHBpPZ2+G901iSbhOfepi7sNI2GwSVBk7K2OvyNgFlc3QCD+HCZ/hzdNVG4
 uvXbeIvqN7JXDhbtXUQvIyvAQyftjE+jU4W2BPaO1STBDggOZ/0jd0K8Kxknyk+s9ZHM
 irbfc8f6Ppxx0q9XoDsING5OzicMaY9gpIOYA6Td6i5rNWDK4oujForoFdIpe+9EskID
 +pYDyd0+akj/m9QxDpus97AvTgsk1wq/VY8db5Qj+RCL95RwkSjnqsJyNR5zGOfEzQ25
 SBK8uZmKST/1qLG4ZvW8cXyrFZdsaAnaTB8hbrgMYHT3IYNdw9Wz2KNX8dZmKDsg4JUm
 LJog==
X-Gm-Message-State: AB4q+uF/4m89Hk3pdXaSj3q340s0Hj4k13NOKltZPMwY4npRexadrlL+
 mQmmZYCYhakB3py6aP8jxQOGwkQ0ruYr0qq9uA94eHgvtGUZLphp689dRlLHe1pUec/XQtSoNmo
 jUJvvQmZ/Tth5SZsurtgaWy0YlKMzRu5918pHGNe7KMrVhO5qeEK3/IOUUzciUAgMpPQywT8=
X-Gm-Gg: AZFdTZdOXiRTJRyqjSlj310KnUshZf7m911K5O4Q59M8c/Xxrr+RkGa4YNIH9ZRF6N3
 uojMxCxjxjFpJiJwvzL+ZeRmVUfp6pRxk+iEab0Tg9kVrdZNXGPgpr1XgfmUV8XuGmqPjS3v+aT
 Ud1jkO3CEoIJpzckZymYZgG3yFOb5iQh2+ZDoCrmdMJWsGUb9993UiGUADjRgAWXe81kjO/3vzu
 2bsyzVIULjMk4nOHyYk5NRdfCIKUJDFLVVvpLhQ8OyDF+aw2MzC5WL5Eo72Qr3qtps701L4jXgZ
 VDbIsiH+w5UDhJMR9YVFufOmtqPk9ftjrezlnYzLbsMwFM42hFS7dhGJILRozHezUCEXDRdIQZK
 N8OznyywdIx0K/mhXfioMc23PUkH7CT1nLLmOt7cBAwadOFfGhjgiI7VbigubIRFlyxYTQK7NuS
 7DLIqsoB3MoGQuLapp5e0nFsd1ZNPL/k4sYNunmv7ZX+J8p9ofnVlHgIjmeb/f54l1zoYjfwaDZ
 3yz
X-Received: by 2002:a05:6a00:998:b0:8e0:467b:9b2a with SMTP id
 d2e1a72fcca58-8e9eaabb52dmr6559156b3a.25.1797315759766; 
 Mon, 14 Dec 2026 22:22:39 -0800 (PST)
X-Received: by 2002:a05:6a00:998:b0:8e0:467b:9b2a with SMTP id
 d2e1a72fcca58-8e9eaabb52dmr6559126b3a.25.1797315759233; 
 Mon, 14 Dec 2026 22:22:39 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm844034b3a.21.2026.12.14.22.22.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:22:38 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:10 +0530
Subject: [PATCH v6 1/6] spl: ufs: rename SPL_UFS_SUPPORT to SPL_UFS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-spl_ufs-v6-1-4059f4af7bfc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315740; l=7662;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=qJzl8bduBFR5gBrSalWWQ6xZXc79KcR0SILDHQTkdq0=;
 b=CeUAW+8y8BLXxI/eOB19d1BlT97assxbqARUGLGw9VGoCEthmLAb81LUMjVM9ISTPcCZczmow
 mVrT8dXrAj+CQaREj79pHJdSltEzNx80s+QZStlZn9wLaM2riUdumB3
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20dcb0 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=sozttTNsAAAA:8 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=71MCIaTRmTOi7WA1sJEA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: Y_Zdu7JS3EtzFItk3_BIUEFNqMUedJ-z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXxv/eAiktxqpK
 g4jK03lSucbuIYngIG5NuBqXRct8/MFbK7ZrdOhmS+EIYG9g9DIQtARitRf3KzzZWu+7dzH2iWJ
 DiW7rb2AI2AVSva7GcxUAamgy+5KSk4uPLdDIFgebbxSPwrVO9QptHVrLs7KjAJ6AW9KmVhbVj5
 sgy47Dl05sVAWKUIpYXsDJKTGEY3kBR2ed0CzMqbkyFmzqYtKychxG5Zjxl/RFOjbA982fzjhvY
 KX9JefwXBtkgo0u53TR936G6ifTivhNbC6MJsQqumqEkPmCMHOy47MGRJu3+L7JtnLHhP5j2xVi
 6GoSO3IKkERCRr0fjzNgz33cU64iVrwO0ME3yGPM//8YMh09HuU8kaQK+Xjxq7fdrs2MSRn/yl8
 xT9Ixt4rBSknbRkMqE8vx9ZjEkrVvGBkHLUrtUReMQrCa8BNgqCD5XC2bT08+NSQFou6JDpd4mq
 xd/ja2zVpwznT6gnjAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX+GwiKCCwdhvf
 JZZTGTCdCMCgMtBhE1AsgtkK9ndyIpZ+//hI8fqRZMkae1qH2RsQKt55e6wEfW/ENlmpNNbso9U
 nFBpDY8sY8eoh/AAreXtG/HK9xKMUcw=
X-Proofpoint-ORIG-GUID: Y_Zdu7JS3EtzFItk3_BIUEFNqMUedJ-z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename the Kconfig symbol SPL_UFS_SUPPORT to SPL_UFS to match the
other SPL storage options (SPL_SATA, SPL_MMC). The shorter name works
with the $(PHASE_) prefix macro, so the Makefiles can use
CONFIG_$(PHASE_)UFS for both SPL and U-Boot proper.

Build scsi/ and ufs/ with CONFIG_$(PHASE_)UFS in drivers/Makefile and
drop the unconditional "obj-y += ufs/". Switch the ufs-uclass.o and
charset.o rules to the $(PHASE_) form.

Update the rk3576-u-boot.dtsi guard and the nanopi-m5-rk3576 and
rock-4d-rk3576 defconfigs to match the renaming.

Tested-by: David Lechner <dlechner@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Squash the lib/Makefile and defconfig rename patches into this one
  so every step builds and the RK3576 defconfigs keep SPL UFS enabled
- Rename CONFIG_SPL_UFS_SUPPORT in arch/arm/dts/rk3576-u-boot.dtsi
- Drop Tom Rini's Reviewed-by from the lib/Makefile patch, since this
  patch now covers the whole rename

Changes in v4:
- Use CONFIG_$(PHASE_)UFS for both scsi/ and ufs/ in drivers/Makefile
  and drop the unconditional "obj-y += ufs/"
- Switch drivers/ufs/Makefile's ufs-uclass.o rule to the $(PHASE_)
  prefix macro

Changes in v3:
- Updated commit description to clarify on why SPL_UFS does not
  need to depend on CONFIG_UFS

Changes in v2:
- newly added in v2
---
 arch/arm/dts/rk3576-u-boot.dtsi    | 2 +-
 common/spl/Kconfig                 | 7 +++----
 common/spl/Makefile                | 2 +-
 configs/nanopi-m5-rk3576_defconfig | 2 +-
 configs/rock-4d-rk3576_defconfig   | 2 +-
 drivers/Makefile                   | 3 +--
 drivers/scsi/Makefile              | 2 +-
 drivers/ufs/Kconfig                | 4 ++--
 drivers/ufs/Makefile               | 2 +-
 lib/Makefile                       | 2 +-
 10 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/arch/arm/dts/rk3576-u-boot.dtsi b/arch/arm/dts/rk3576-u-boot.dtsi
index 8db9495c6d4..a075f1e2cd2 100644
--- a/arch/arm/dts/rk3576-u-boot.dtsi
+++ b/arch/arm/dts/rk3576-u-boot.dtsi
@@ -81,7 +81,7 @@
 	bootph-some-ram;
 };
 
-#ifdef CONFIG_SPL_UFS_SUPPORT
+#ifdef CONFIG_SPL_UFS
 &gpio4 {
 	/* This is specifically for GPIO4_D0, which is the only 1.2V capable
 	 * pin on RK3576 available for use as the UFS device reset, thus
diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 4930ecb0861..c837f831212 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -1639,9 +1639,8 @@ config SPL_THERMAL
 	  automatic power-off when the temperature gets too high or low. Other
 	  devices may be discrete but connected on a suitable bus.
 
-config SPL_UFS_SUPPORT
+config SPL_UFS
 	bool "Support loading from UFS"
-	depends on UFS
 	select SPL_LOAD_BLOCK
 	help
 	  Enable support for UFS in SPL. This allows
@@ -1650,7 +1649,7 @@ config SPL_UFS_SUPPORT
 
 config SPL_UFS_RAW_U_BOOT_DEVNUM
 	int "SCSI device number of the UFS device to load U-Boot from"
-	depends on SPL_UFS_SUPPORT
+	depends on SPL_UFS
 	default 0
 	help
 	  UFS devices are usually configured with multiple LUNs, which present
@@ -1663,7 +1662,7 @@ config SPL_UFS_RAW_U_BOOT_DEVNUM
 
 config SPL_UFS_RAW_U_BOOT_SECTOR
 	hex "Address on the UFS to load U-Boot from"
-	depends on SPL_UFS_SUPPORT
+	depends on SPL_UFS
 	default 0x800 if ARCH_ROCKCHIP
 	help
 	  Address on the block device to load U-Boot from.
diff --git a/common/spl/Makefile b/common/spl/Makefile
index 9c94e8f143e..9714ada59f4 100644
--- a/common/spl/Makefile
+++ b/common/spl/Makefile
@@ -38,7 +38,7 @@ obj-$(CONFIG_$(PHASE_)DFU) += spl_dfu.o
 obj-$(CONFIG_$(PHASE_)SPI_LOAD) += spl_spi.o
 obj-$(CONFIG_$(PHASE_)RAM_SUPPORT) += spl_ram.o
 obj-$(CONFIG_$(PHASE_)USB_SDP_SUPPORT) += spl_sdp.o
-obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += spl_ufs.o
+obj-$(CONFIG_$(PHASE_)UFS) += spl_ufs.o
 endif
 
 obj-$(CONFIG_$(PHASE_)UPL) += spl_upl.o
diff --git a/configs/nanopi-m5-rk3576_defconfig b/configs/nanopi-m5-rk3576_defconfig
index 88b6d0f9e86..edb71b87a7b 100644
--- a/configs/nanopi-m5-rk3576_defconfig
+++ b/configs/nanopi-m5-rk3576_defconfig
@@ -23,7 +23,7 @@ CONFIG_SPL_MAX_SIZE=0x40000
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x60000
-CONFIG_SPL_UFS_SUPPORT=y
+CONFIG_SPL_UFS=y
 CONFIG_CMD_MEMINFO=y
 CONFIG_CMD_MEMINFO_MAP=y
 CONFIG_CMD_ADC=y
diff --git a/configs/rock-4d-rk3576_defconfig b/configs/rock-4d-rk3576_defconfig
index 93faf09962c..96527c3faa0 100644
--- a/configs/rock-4d-rk3576_defconfig
+++ b/configs/rock-4d-rk3576_defconfig
@@ -23,7 +23,7 @@ CONFIG_SPL_MAX_SIZE=0x40000
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x60000
-CONFIG_SPL_UFS_SUPPORT=y
+CONFIG_SPL_UFS=y
 CONFIG_CMD_MEMINFO=y
 CONFIG_CMD_MEMINFO_MAP=y
 CONFIG_CMD_ADC=y
diff --git a/drivers/Makefile b/drivers/Makefile
index ff6853b06a2..5fc72932652 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_$(PHASE_)SERIAL) += serial/
 obj-$(CONFIG_$(PHASE_)SPI) += spi/
 obj-$(CONFIG_$(PHASE_)SPMI) += spmi/
 obj-$(CONFIG_$(PHASE_)TIMER) += timer/
+obj-$(CONFIG_$(PHASE_)UFS) += scsi/ ufs/
 obj-$(CONFIG_$(PHASE_)VIRTIO) += virtio/
 obj-$(CONFIG_$(PHASE_)DM_MAILBOX) += mailbox/
 obj-$(CONFIG_$(PHASE_)REMOTEPROC) += remoteproc/
@@ -77,7 +78,6 @@ obj-$(CONFIG_SPL_USB_HOST) += usb/host/
 obj-$(CONFIG_SPL_SATA) += ata/ scsi/
 obj-$(CONFIG_SPL_LEGACY_BLOCK) += block/
 obj-$(CONFIG_SPL_THERMAL) += thermal/
-obj-$(CONFIG_SPL_UFS_SUPPORT) += scsi/ ufs/
 
 endif
 endif
@@ -125,7 +125,6 @@ obj-y += thermal/
 obj-$(CONFIG_TEE) += tee/
 obj-$(CONFIG_ARM_FFA_TRANSPORT) += firmware/arm-ffa/
 obj-y += axi/
-obj-y += ufs/
 obj-$(CONFIG_W1) += w1/
 obj-$(CONFIG_W1_EEPROM) += w1-eeprom/
 
diff --git a/drivers/scsi/Makefile b/drivers/scsi/Makefile
index c9af60d5d03..6d1f57bf101 100644
--- a/drivers/scsi/Makefile
+++ b/drivers/scsi/Makefile
@@ -16,7 +16,7 @@ ifdef CONFIG_XPL_BUILD
 ifdef CONFIG_SPL_SATA
 obj-$(CONFIG_SCSI) += scsi.o scsi-uclass.o
 endif
-ifdef CONFIG_SPL_UFS_SUPPORT
+ifdef CONFIG_SPL_UFS
 obj-$(CONFIG_SCSI) += scsi.o scsi-uclass.o
 endif
 endif
diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index f174ca0841d..2616d3804f0 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -78,8 +78,8 @@ config UFS_ROCKCHIP
 	depends on UFS
 	depends on DM_GPIO
 	depends on RESET_ROCKCHIP
-	depends on SPL_DM_GPIO || !SPL_UFS_SUPPORT
-	depends on SPL_RESET_ROCKCHIP || !SPL_UFS_SUPPORT
+	depends on SPL_DM_GPIO || !SPL_UFS
+	depends on SPL_RESET_ROCKCHIP || !SPL_UFS
 	help
 	  This selects the Rockchip specific additions to UFSHCD platform driver.
 
diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index d60440ca119..c2744e32b96 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -3,7 +3,7 @@
 # Copyright (C) 2019 Texas Instruments Incorporated - https://www.ti.com
 #
 
-obj-$(CONFIG_UFS) += ufs-uclass.o
+obj-$(CONFIG_$(PHASE_)UFS) += ufs-uclass.o
 obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
 obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
 obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
diff --git a/lib/Makefile b/lib/Makefile
index 925cb619807..6d1825028bd 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -151,7 +151,7 @@ else
 obj-$(CONFIG_$(PHASE_)SPRINTF) += vsprintf.o
 endif
 obj-$(CONFIG_$(PHASE_)STRTO) += strto.o
-obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += charset.o
+obj-$(CONFIG_$(PHASE_)UFS) += charset.o
 else
 # Main U-Boot always uses the full printf support
 obj-y += vsprintf.o strto.o

-- 
2.34.1

