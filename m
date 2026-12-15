Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C58B606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OZ9BVyB/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXDDGL5j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLT5EaUa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D780960AB1;
	Tue, 15 Dec 2026 09:48:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fnNctBVHekHe; Tue, 15 Dec 2026 09:48:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 09B2D60AB8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328117;
	b=bwor+asnjn9wd6UDCi0v7bZFprKmdhj+7NbsXHxnogKDmJunHc/mRsrlAKrvYRvtB3uc
	 c2FukQXp3W68ABkKb64anM9l1+2M697DcZoMo4MB5ScfPf41xS2dR45ICJ5DP3mx/djsn
	 qRKWaA7vSJ0ehzHaJWsdB5Uk8FyoNzR94sYL32LPQJS85Bsem2dpA+dysqxgBrmqAhj33
	 U2y7CmPW8eEPLPEMYBIQeOnarzSiYT96/sZSdgMoAJteWYQP2bXDGuQOl9nlsHJUvj4HY
	 kdCgCZBVu+TzryUK7WbkIGw+B0GAC1rcn2ZmnU1iXLEkhwzMaKQexKVd10mA1IVz7tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
	b=jH29QCkQfJsVuDiMhx3hb/0l1/pYnYV6HJS9alwb/i+tUoEPzZOeP7vY70yr3q8ZfhtZ
	 QlTl7pVx75IMCs5xTrdmH9ZjiUifU7glLICv+ln3yjYrapDGpMIl6FNytx1h7W6FiWsn5
	 Ckpa+j6RXS4q9VlVGbb+gzTgcduzuTZ+kYRtlZoeSUFMw7dMSaAfFtnfOCtD95pchj0Wf
	 PUO4gONgS7wD4gFE5tF+sgbQ8Gtx8S0vgNHP+DTuP+xX6XpwpNciq/k7s1j0NangGg41B
	 7mOZgN7AS7vsl5IxIMkmdd2VnUdC6JzvqHTKO2+Ca83W4CgztMMh41EbznGQTzqgsgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328117;
	bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OZ9BVyB/ZuRrQudEWJJnIbwc3bOqUWBFEqcA1dCElZLP1A8QXcbhq4NCrw4y/Q3TP
	 HvAjDvcZvJ9DXwiEOR9kRr3LB2oehhf3Dp8YS6p1OvyAmAOSCKPPvAZ3KZ+ilqh0+Q
	 YuuVKYkyPEn1xlZd1tVIbd+Wcc0JikjImgSI4eiJ6fZ2yQuUBqiO1pYT9c8Ys5LWcW
	 8EJgBAkhDYj4NWbmtku4V1MgxrrMXNOj3QNI3zVnJ4Y1tTqBYDnp2z4oy54qYUuFSR
	 qM98p3ORQMKUqrNo9Q1d5tLtQe9bH5aaoZMYvx8Q3IW3gfycIdaXVCbLM6Lpx0zMC/
	 rqzoUXesmV1Ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09B2D60AB8;
	Tue, 15 Dec 2026 09:48:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B60BCD3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B82A4005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IPQJu0ozsbb0 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4C4C240042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXDDGL5j; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eLT5EaUa
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4C4C240042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:34 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF6nDZT1748462
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=; b=YXDDGL5j5q2RVTo3
 UQ+WMdGBX7doHHZszLVMxp140Cv3egUt6VnVdRQUXm2JuTr0nFV6N8Sq2KgPMRJF
 UyN45zk5frc4Fr4G+8EI5vP7q+CsLPZszhOuknu2dUif0r9DVMjjlGFmR7PuY7Cy
 Sm3VHb7PdLYx8ZXgqM7Y8JAoUEzhfVARvVVGPnJkn2zRQsX6g9zix17qJzjFgPUR
 QygaOIFDedrNS+NrGDTCbaL9/WZx78N3K70XHuy5XdWylIhkQW/7H6OJq/xjwIDw
 FgxyAg2nOEEUxpHaCXdueaVuM7XO0GY+6jhcDmzotd5XIrHDBwe0MHSOycCWIytw
 5NB8OQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0t4h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:33 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b60de2726bso725432a91.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328112; x=1797932912;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
 b=eLT5EaUalPpWYSFXit59zgkSZLTg8LkAo7dihtl9gD/zPsEj+7FCFIW8Pl4xhVXtb9
 W9i4s/wL4VRGvjylV0Xmbrn8Bjf8+ziOEPqry4hG+l5G2XY0BmxRxFomkxp2/yoWvUrX
 oPKuMHx0ENvMhvbw9DG+ecXPk0fBfFKciHSBiIsN0VzeEwjF5/5Gc8JoH0RoK16WOZ6b
 jtv3+tG7IkoNd9eYVsxfN0eI2J6xx+3+IGX//ypH7cSXm43kNQMboSHBXy3qtPyAyBaR
 pL27irnOBj+E3Tc01IUI/f38hs4QOX+d8B6FKN5zEWTJBScVyMVU9ixk35vjGAj+LAyt
 LZcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328112; x=1797932912;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
 b=e6+fgtDzffthCUigMtYYwyis88lOhRfB8VOoMkNMVy27NxQ9UdGtBp5pKOqNeGER3i
 A2SHpIzLFLe2Nw4Z26QYIlusjVj7GDWfkQQUpuajt5a7zqDWczM/gtm5BWyXjjUObt1K
 meAURCYfcfSCU+EaVvdtcKKJb1SOezLdsoaglRxlgeP9ldBYnmJPgRtTKadFO9TsUnbD
 08hnUQCakputkIg/mi68mtuFvznqXCNOEpg8R2okGH67qcBPEt2OKp/2sQ5o1xiqsJFT
 6F8pyUOMPhcD4n+DkKf85JukZSOQDiAXv25iZojJOUd9SZ7StHo7VURfMg+2CNVl4ZQD
 OwvA==
X-Forwarded-Encrypted: i=1;
 AL+hErHHpeisUFHOj770/YFxzVbPT/GJv6jpSnQBDNroUHO/pdCGAuy71HCmdpev+prX93V17OEZ37c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHK1UcVJ+59bD7t+q8lNUw8TF1LJB0LbziQdy4yLCzUjpio7+j0
 qn92OiyPwWD9vf/ZeCROlgfEnpY93gvP1KlBSg1JWJXDG63RNRBfoBSgsV7/hoyQX3ft2Pi5DpJ
 M+5EWLykqo4QywGwPrM1yZyHqZq3jhAe0B9dLC0xxhMHTIZWF2aF2To3WsLAfM+yvgCI5two=
X-Gm-Gg: AZFdTZdNwe0sa49UHAFlLSZqWzrdUsB77OORPEfDu3fRHkxgvk/XevsuqrnGvGm9RhF
 YQAOJJaxhCVAhHm4PLqp0hvjdk/kp1kPA1cj2HT2Qijq2099BlpaZbXhE78jJ/jExrY1BbehqCz
 AhdCYbI3kYfP6Bd18ubn31nwIxuRFc/cI1xr6ozmGjiZfa5SvuyCz7SNaebtXuuNrRBoDTqcLGG
 EJf0NiNg2bzLxdmUvB4HIStBcFWz0/2a+recYLTJmh0prw6mD6+2d2WkpJbSVMXvQ1tGLCycadh
 JyqN80X9DrzB6w+pyvUCfsLpkAFHnAZsxlGy6eEPEzct9d2Mh0G3iQFXU+4Y2loUnUUKCqSOnJ7
 X+JOalAQMUsYoICQKY3GZt1Hl0L3w3aWRXFYJ/5Iy03jPWFuG/RikomHwWF7/2YR/Ws8zeYXRed
 7WgUJ+rON0GmZEa/Jdz5H+lDslr/SgPmSwYGbPtleeYo/314GX2AI1iTmghpMeYVFJbCiI47TVd
 gnSng==
X-Received: by 2002:a17:90b:4a12:b0:3a8:c0cd:57fb with SMTP id
 98e67ed59e1d1-3b8ea019835mr7596806a91.42.1797328111946; 
 Tue, 15 Dec 2026 01:48:31 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3a8:c0cd:57fb with SMTP id
 98e67ed59e1d1-3b8ea019835mr7596782a91.42.1797328111398; 
 Tue, 15 Dec 2026 01:48:31 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.48.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:48:31 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:17:49 +0530
Subject: [PATCH v5 6/7] test: fastboot: Add test for block partition table
 targets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fb_gpt-v5-6-7af8fddc07e4@oss.qualcomm.com>
References: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
In-Reply-To: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
To: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=4525;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=nNUlQAFQuXCWLaLjJ5HSDAAfrvTl8d1x1UtqrezNbu8=;
 b=v1OhbER4m5hZW8QKzmr8E/o+is6In/eou1n2VzYmThhaxTBWaZr8fWSOj/wXTOwU0p/2dbpTj
 YpPeRfu+jT1A8Ng/oXMUD9ZXbPX+Sa0npMspqJRbHijvQOaZiju2vUR
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXzQxWxZiQd3LA
 VPQU1YNGr5A3t5CSIckCSWo8R+tkm81t4IcOYweT5VJKTHrgo6ZtR7G5gxtI3jCMRGVo+rHzv4Q
 wMGGO5LiKbZCpXkfI8AL0hXvSnTD0+w=
X-Proofpoint-GUID: RJrn2Cci_aXILD73XWDklumrN0jbtZ78
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210cf1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=bgMh1S9iD9p_vpI9qNAA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8qlXGCFrDYOx
 dMuVMn17DYNZ1lpHLl+0cybxRXrOFCKovCRCwsGvUJlvuqrSOa24MixQgaFYoMgmBZuxZDjv+eh
 r8dum9hx4wTLJarODHhrfTeYhCGnR9qlGEAAdmDT4BshAItdZIfKO2X029ePjmtWE5ctPorIPSA
 y1TdkYkcgXvBZQiUvAR6bSJTa0uw8ZCYUpUOHnIgcTDDKaxfuUk4D4NIXarZ7YTaerp8T2o+cxD
 7cJ/5xYQjxY1YWvJDZE5BL87Af0qfyDlOQZI4A6wEHUKebmByLHboqz6BWWsws4aWjsovi13aSr
 VafURAH0TDVmPuCmWVByo1IV9UGkxUb8bDGTK4+aHwRNYYJjNAjgEil8r+joEL1jU3uRvSTdcj3
 jhpYlIjRlJL+loDgRarx1u02LhhivJA/oxxkhSeDOp5MOKkcN+zrQz38+T7X+RlwcT5k47WsW6C
 87A1K6ymyMTccAwNBCA==
X-Proofpoint-ORIG-GUID: RJrn2Cci_aXILD73XWDklumrN0jbtZ78
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038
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

Add a test for fastboot_block_get_table_dev(), covering the default
device, an explicit "<dev>#" prefix, names that are not a partition
table target, an empty or invalid device prefix and a missing
interface name.

Sandbox uses the MMC backend, so the block backend cannot be tested
through fastboot_block_flash_write() there. The test calls the lookup
function directly with the "mmc" interface. Lookup of ordinary
partitions with "<dev>#<partname>" goes through
part_get_info_by_dev_and_name_or_num(), which is already covered by
dm_test_fastboot_mmc_part().

Also check which names fastboot_is_dev_spec() lets through to that
parser.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Test fastboot_is_dev_spec()

Changes in v3:
- New patch
---
 test/dm/fastboot.c | 82 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index 5b51b6bf9dd..3696c4ef378 100644
--- a/test/dm/fastboot.c
+++ b/test/dm/fastboot.c
@@ -6,6 +6,8 @@
 #include <dm.h>
 #include <env.h>
 #include <fastboot.h>
+#include <fastboot-internal.h>
+#include <fb_block.h>
 #include <fb_mmc.h>
 #include <mmc.h>
 #include <part.h>
@@ -93,3 +95,83 @@ static int dm_test_fastboot_mmc_part(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_fastboot_mmc_part, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+static int dm_test_fastboot_block_table_dev(struct unit_test_state *uts)
+{
+	char response[FASTBOOT_RESPONSE_LEN] = {0};
+	struct blk_desc *desc;
+
+	/* No device prefix selects the default device */
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 0, "gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(0, desc->devnum);
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 2, "gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(2, desc->devnum);
+
+	/* An explicit device overrides the default */
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 0, "2#gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(2, desc->devnum);
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 2, "0#mbr", "mbr",
+						    &desc, response));
+	ut_asserteq(0, desc->devnum);
+
+	/* Names which are not the table target are left to the caller */
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "boot", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "0#boot", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "gpt2", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "0#gpt2", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "mbr", "gpt",
+						    &desc, response));
+
+	/* Bad or missing device prefix */
+	ut_asserteq(-EINVAL, fastboot_block_get_table_dev("mmc", 0, "#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq_str("FAILinvalid device", response);
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0, "foo#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq_str("FAILno such device", response);
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0, "ff#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0xff, "gpt",
+							  "gpt", &desc,
+							  response));
+
+	/* Missing interface name */
+	ut_asserteq(-EINVAL, fastboot_block_get_table_dev("", 0, "gpt", "gpt",
+							  &desc, response));
+	ut_asserteq_str("FAILblock interface isn't provided", response);
+	ut_asserteq(0, fastboot_block_get_table_dev("", 0, "boot", "gpt",
+						    &desc, response));
+
+	return 0;
+}
+DM_TEST(dm_test_fastboot_block_table_dev, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+static int dm_test_fastboot_is_dev_spec(struct unit_test_state *uts)
+{
+	/* Plain partition names */
+	ut_assert(!fastboot_is_dev_spec("boot"));
+	ut_assert(!fastboot_is_dev_spec("foo_a"));
+	ut_assert(!fastboot_is_dev_spec("a"));
+	ut_assert(!fastboot_is_dev_spec(""));
+
+	/* Device specs */
+	ut_assert(fastboot_is_dev_spec("1#boot"));
+	ut_assert(fastboot_is_dev_spec("1:3"));
+	ut_assert(fastboot_is_dev_spec("1.1:0"));
+	ut_assert(fastboot_is_dev_spec("1"));
+	ut_assert(fastboot_is_dev_spec("a:1"));
+	ut_assert(fastboot_is_dev_spec("a#boot"));
+
+	return 0;
+}
+DM_TEST(dm_test_fastboot_is_dev_spec, 0);

-- 
2.34.1

