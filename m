Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253E0606A684
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FocrzoTB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IruhEdgY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BFK6KA7l
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E30BD608A3;
	Mon, 14 Dec 2026 17:07:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id om4qjQJ5Av8Q; Mon, 14 Dec 2026 17:07:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2509A608BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268050;
	b=PK1EN1hDTLSFLZbIdgoEsvDHYtD5wFrZofZk5N1DsNW3+UuYMSrChtYWsiahnwrXYUB7
	 QitlpIDDeQXdVxDynEie8M8Wisx52zu1JYQqt5z9yJmIuqokFgVnnXX8flPlwA2aQ4Y3N
	 BnRQoBpRZPWC/XEjvvTPY5RU+y5UZpj8a4PTx7EcYAxPrKonWaqjVy7WjBZhjIZ5yt5wY
	 qAhEPrgFfrWmn3CRZRLhi+fcAi2mXsUDUPiTLnlFU2lPecmVp3cpfNVhpl2vwhMAr+UN9
	 Vk9p79UODlNBqrcAF3R1H8jEv6Uk+vCOonst91uRVad+KUPyNNzdovyCRvGzHXrvTCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
	b=jdjeIFO9lEz1YmVf7P4cgUVBll2uvrcvOPjS0dHbfeftZKrL9LifnkEOfhieB2m5zutk
	 IXgscgj7MUwdslej0bEju+MkudWCXmUBAb6f2PxpyUW/R9L8eDfABYPFRty8Ez+RzSw3Y
	 0KcMDlIvgF06vYTcLp7/xtqdnyB7VB373KO/m1Jst75IocZH6H4qWui+DhDWghdmgZjSC
	 G0k/Be/1gON2JzcXtYwKFtQPUM1W0k/AgqDfWjVeA98i82QZJ++jMcfQ7Qq7bB+JoA4UQ
	 FibBZR7dwDNS6JGcqiIQYoX+dMZ3F3PohTsrElHBYUIO1fp5Z81dNHohvxyJhHiAtcA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268050;
	bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FocrzoTBMIE2W735LBxDUhUmVWAy9VEps+8QsWIfY/Ljb6yeygRosvyA8czqJnv3M
	 1GZl9K7L/Itv6DmvJ+CvNqXUVC/14lJMWagA/Tioj7dkORnFRGQTRpShX+9BeGsVJb
	 SclIYyPQPa0ACkKtAXXrp6rO0fh/gYKUQ1f4j9COmB5h/mk3v2tUYhHsR7EkF0bjpa
	 tzoSuxHGwQzCHijB6bv64YCwR9kFDaJFfVzd6+nHIpywbNj2qT4T1KYDF89NBTFVkM
	 rIcm2VL+U5pV/IZz2TLeYhWmgIYna0ipY/UAOND82qgTzXyINlTaObmSPoUDil9lO/
	 j38vuS6ktFPDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2509A608BE;
	Mon, 14 Dec 2026 17:07:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 153DF25C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 066A740131
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wv-ODjhuokSq for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:07:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1E81540076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=IruhEdgY; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=BFK6KA7l
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1E81540076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:27 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAu5n1862895
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=; b=IruhEdgYrL+EcD0n
 xN/QhDHzoJ45KMn+/1qNUxXC9Bq9lLxNdf0StPgO+r08RdzeYqzDx//cIK0AwjV6
 bymsVsS915WMe/YdpRlevH1dNCDGtVspq4rHlBCZPs/e7145EIuyV01i3CTboxG0
 kymG5Xx/M15JmIc1ZJhBm44prldux6RsQe/2aqq24Ron2Z0HQqnwkBSQ1rofNELY
 wNIxpE8RHmBcSiGF6Q5guRd9L9UgtjcULAodH3ylzE6XHxbQRMtvPukvCBq3+/v0
 Dl+MufBcG3pYqEQUOEymdqGdEC/JnqzFd7jmo++KTlgAEL50zRCIZoYSrvIE4Vg+
 xx6Gdg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f9fbt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b44bcdb096so3161927a91.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268046; x=1797872846;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
 b=BFK6KA7l3D3IqEE7W9fe4Su8bU3mInLRd8PJd3J0ZffCcNF2x8PlRHQ/svX5pLlpYX
 F4PVeBqr5dUh8R9xCOPuByvGWQkcNdQvzI+4xN153m7zSKFUNFps0rEWKbhVccmSpVso
 iIIwfnAGiyf7y3IjJJPciz5xXvKq1eDg9RWtkWwN71gTpMakiZIGxroq/DPz6G185sPJ
 rMXJv63LAlrFcEeofv712qNwGT2fYdpTLOznnfPqMcJ1WJBuj7E7kkEMTGAGWGwCRlAB
 jFbx6618UbOhpuRtgSEkfww/8lYUjID/mqK3PCRakRIsdJ8qmPChGQUSm7VjDL+bojPD
 NGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268046; x=1797872846;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
 b=J0SeufAzmcwvg3pwP73PseYYUCcyUlG9BRbD3JKidKU5ka1WrLYfZiGXTYQLRNBzG+
 WoQ1otTLnS8m6QU/WR+NejX0E37YzM+D6SuVHcX6h6LXBcFvE5RSfbXmj/cPHpZBWlae
 LFYVTDBx6OOs3RnloPROuNAbbVGEvpH+E878VttIFiaYTDks0XRUqEBoH1jQjbO/Mry9
 Adpa48XycXFhkWLaAVArzIpT8qcaRKYdi6gHUpV5y9uLbBFqgvr5WHD8yW/wFd94yUqO
 bxhXRBn0WqUBJZycnnUssaj9dFQvw0+dTI8+lfxudMiKeD+YgiihPk7L9/AmJBFcAw+B
 SNvg==
X-Forwarded-Encrypted: i=1;
 AL+hErHUueFQsjQzdPqlCbLdrt4ohwYy13d4Zt+9uq2BvjNJTrwuI/Eclgu9H//1gtQM0NgipIg6/Y8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH8w4vYRhZuoq0u9TJwBJLeBYe4Dpmz5/LUCOctu1cjktjixKAQ
 U3cZ6s10pvYrKKPdGqdrmcgc3+N4jhgiq0NUy2HnkQVsWViXIO6QoK/kxBnjeiStQ0XDatgLRvJ
 o82OMzQBBaHFrK+ZyGaibsr0Mm9wzM/6Tspl270i/ywazz1ySPBT2B5W88vDcNSdZl9OlB9A=
X-Gm-Gg: AZFdTZezX2Lr7+Fdl+T3uTED7RtiP280IJfKS6rFUJm7qgCUp3iLVrMfXE8b4XpJ134
 8szKd8lywxXa3X8bEdTCoynDe91R4hB+Brv2nY1qI9XP5meSHkzCuHIcOsJbmJJhX+8RQGIo+HR
 rvd3pbjX4NbXEIN/EkoEZtJE8577zVlo7jbFyO3KgUixzOqutlH/MRde6ygUmcaU6pisQ7Ecbns
 BbfG1P6bdVZsKIq/m4MH/1JcIBZMLbw2KIwcXemEZMKez00qcQ4OH9hWJ2RHyg+xFtaychdOLah
 y21UQwryn3AK9gcuu9QOpNgdkeICNEDDBQzIz/PkBdO0D6PZoZNmxUsb7F4Oc3lZczTiWkMcVxL
 aQCVTfv1Y1xMt0WGFlrXCX8Rzsxa7tsXSe2AdNLfdc2HDQFEsmI7JzX0GsuSYcc90fGMOuE4Gq0
 TLQ3xCGcTnd8qKjeBcj6hkVJNEnCnAbGoZkz5u48o8a6S7LrVaavVDeGxAWq5vi97RmPn9qEPyl
 lhZ
X-Received: by 2002:a17:90b:398f:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b8ea0126cdmr5584451a91.59.1797268045625; 
 Mon, 14 Dec 2026 09:07:25 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b8ea0126cdmr5584413a91.59.1797268045106; 
 Mon, 14 Dec 2026 09:07:25 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:07:24 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:37:11 +0530
Subject: [PATCH v4 1/7] fastboot: block: Fix NULL check on blk_get_dev() result
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fb_gpt-v4-1-645c4b448c2b@oss.qualcomm.com>
References: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
In-Reply-To: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=1126;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=6ui2ygHpnpHnSAVLH983P8152ogI95KmgM+IzA/TT7Y=;
 b=rw6v72bz7y+v7iIY+UcWzbCz5K9CJMN+HaHkdxTQ3thT+DRlVTvyF89BWbjJQRA5MbJRnWtpf
 IuNq9Bowzz7ALOuD/BrGhoSXghKZS660EmZZEPfo5lwMZirTWnv898r
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXy4Gjf4WN1AWE
 60DEzjy8B2h8ZkPaJf1ZEHygR6oKdeX9nbinGdvTubO1bgE0Z7djntBHO0DXPVu6ndwRw9vfVVz
 fJPQBeJj6sUDB7sDX4esLqcxlsHnBs3A3+y1TJMda0skusOnMNk6vtYJQlbt/Og0dYjeWrbsOpw
 dahW/vIbP7C5fTo2zLXzzu46nMZJXQpEqAXk0bCGxOZyscACybTLJNdDEryvZYHq1u5zgbSe70k
 cdasLkoGG1/is1cCmrD38FwNoR80r7eIpTp99TjBFQmSpwEdXl9kDcjfwmOudPW1OlW6o4qIXu3
 22zgMyZb3k5ukUk5ZPUUi5BbnX7fLM9Crt5Zy8TcNm4TRZJAR1mU28uS0T5u+onAlbWbgBEHYyf
 TVLTQCyD7QSBpXJoOOH64TpPKsWao1w4ono5tmDoAi+5/hiz13rXtDC5/VzdQASzTa6sFTvR+r3
 pp21NV4/KDiqEWknuhw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXzAPfife7B7m3
 AQVwUy7dUsd5e1bOqC3Gvc/e3hx9QJ8+RGP3Wfx0mAp8KEB8ERSDxdHD4wFQingKOsY2yPQ65Pe
 x2fujTn2AVAcbVL+2dVWhIvybMPUT2Y=
X-Proofpoint-ORIG-GUID: 0yyMvOD0Q6UKDdKH1nl3rEVAHEe59tLF
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20224e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=3WdiRz65hKaqbfPnIKYA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: 0yyMvOD0Q6UKDdKH1nl3rEVAHEe59tLF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140068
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

fastboot_block_get_part_info() stores the result of blk_get_dev() in
*dev_desc but then tests dev_desc, which is the caller's pointer and
never NULL. If the configured device does not exist, the error is
missed and part_get_info_by_name() is called with a NULL descriptor.

Test *dev_desc instead.

Fixes: 4bf92b541af6 ("fastboot: blk: introduce fastboot block flashing support")
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v3:
- New patch, split out of the device selection patch
---
 drivers/fastboot/fb_block.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 68593244ab9..16b94b8a0b2 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -147,7 +147,7 @@ int fastboot_block_get_part_info(const char *part_name,
 	}
 
 	*dev_desc = blk_get_dev(interface, device);
-	if (!dev_desc) {
+	if (!*dev_desc) {
 		fastboot_fail("no such device", response);
 		return -ENODEV;
 	}

-- 
2.34.1

