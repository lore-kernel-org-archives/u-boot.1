Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B61B606A327
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zrDjpnIi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADpRpApq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/B0dcQ2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DDB6880DEB;
	Mon, 30 Nov 2026 17:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i_5ItyYoK0RO; Mon, 30 Nov 2026 17:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29CA580DFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058021;
	b=Oy0a2cnsCR177vNqw5FKQCfPx1zjlfx9/YF5l0Y1l9kWQ8URDerkTo6Dc9dDt3C9uMab
	 MCPQixU6aIUeQI7ef/oKZJXv3io8xqNA0fZapf9sfs3dfzvwMxm1Qmh2wKbxzDoVEtFc4
	 +cwDYgKxxu2okWeeS6J5PCiprNEAaLUdx0cJhmbpQUMl+C3/vxKbgfukQ05ywCaBBWt1l
	 lLPhVfWyeQe35p9Rg1VtJEMaC1UwIorNbRP40tthohxL2TWRR8GsE5c+sfid3gYend1xB
	 TcRsio5+lVNrMwQ6iX2dN3nVjU+DjMLAPF1bBlLqycAzht6jXSZpapP3qOaOS3PMxhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058021;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
	b=qIJKJ1jPMZ6+qce6Tj2gcc3gq5njXjHKwLxtdAPucBJjoqQF3llboGfzipDcO+bxKI9x
	 SAdTWO1uBampePRrQMAsxHK4scn2olhSVvL+qDNR0X+iZrN7h6Je47VTZdMimfW6hTq7j
	 p1bzcfToILmgs1dKHO/0QoFoseYdX86yKchFgwtN2kyZktV/vZDVoUDZohVuy5cXugJqw
	 EKmVcPYTyLhmW9OsT7vRPB7JxAlwVtpsd2ifg48rrh2W3vRGKWIykfSBo7OlBELR2/5Uu
	 oNRiwEF//9s7nxaF7jLLBgNM2YQmmq6fiC76/Brm59Q0L6DTD2ne8b8wsg+tQchYWBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADpRpApq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/B0dcQ2";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058021;
	bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zrDjpnIixFvjAbZSkRxPVJgYzfyXwlmoQr2SMQPlRfPCe9c/DOXVa75ZKEx/fQ1ov
	 KHsuMx3UbkCDjdyZTTMx0shAi2Nyaos/ugR+6qBT6sVhFQfYPHIaFyX6XLdHQvhCuF
	 r7w6u3gZGhVlA55/AJLwKq8G/BOLKSlYA7zQVgLf/YVReOCxCKXHoGVLjpDgu9cyBV
	 Tbg2CYHh4F4L/Qd2yi4/F1iTfd9rP3jtotxVCqHBEprnVTDWfDg5Jv4XHJmnHg/vGK
	 TcqI3CjQE4EeoPs7Rm3NAFhVfUViUL472diSd7ie7CiT9AHVpZcPN49VhImdOUFOsD
	 5BgqQBTOQgzVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29CA580DFA;
	Mon, 30 Nov 2026 17:00:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 36228373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1C0D280DFA
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FMjZCWdAH91S for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:00:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6527780DE8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADpRpApq; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=H/B0dcQ2
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6527780DE8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:17 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjvXZ1406653
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=; b=ADpRpApq9VTZ2i0O
 ABz/wX7XL+gRF4VvknKY0x+CVGb0AA0GY+FN8vq55H/JHz15ElXgJlPHFZQMDsOj
 4e5SW0+yZfnv/FL8UVvP8Z2i4T53E/ijHMmhzu0EII6TWGwJwgZoiYw9iDQnlygK
 Q8Q7kz0SpGfaUaruJw48ScYy5KREmaMCo6EEXcvWCnOkCBIEMOtERyuBrk7tDZmx
 v4sul4xUxMyWojqZ6pCkm+NoV5SFg7AoRDGlXZiioceJSuBYRn9hD+Lmilmj5TVK
 dQkGi/y+5AKbM1TwtThRfneWhsF1sOLZx5sPalebKJxRjkB9bYj32GJ6tqtOUFD8
 G4niwg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjbb4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:17 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5b2ee674cso1629255c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058017; x=1796662817;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
 b=H/B0dcQ2d0Q2xxzO6OCx70OVwuFqgq2gDFlPC1VDlPMLkWA5hq1T3CGs1Ud86xQeTM
 muUdAEF31TgjMRMRBp8ZokK8lXf6iNx/L1A4rjSfiXFV7oZnq1GL4GsfcS6HlhOz/cyG
 6HR4D8b8XWooFB3q6kWcv+1XT+223TlaBszETV76cIq2xn/7hEXHj7HM+7Zgw42fVDia
 Kz3N0zG1m5rcxIlYCzZSCy1JgJQJMxJ/5m5uOa1Jvp62YCGJmMwW4IKgHqYw2tY+bhN3
 UWR3c3X1yJXfxXn8qDnkzFTK9Ex63YZj5PTMZ4n9bl4muGuVT+lueCxj6aVlYc8urje+
 4pvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058017; x=1796662817;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
 b=JORjzgKUmnQbUItdQQjqiIEIIkFnqwK8ONqDMDpL26p1Rlyk5UeWegcCnVPeLbAYfA
 IBCDiFINY+htjm0Iel7KS4LIbEhvms15Hke/XwvsIR1cbOzBWYTVPP2rE63kuD03npVv
 9kVA8G/RN6aA1byPeOQfDODxiE1AFHDBEPdd8trQ42LOHJ7VtcD6w8UelERvYx8+Avlo
 FHbqNpBOh+NCZZJc5AeH309LubTV1zRUH3Y5nBGshDh8OiHCHRl2YvVTNu66IAx4r4Ai
 tC1SLQo8OXXRpBI6Ui0jwiKOlogZmYWcEXS/UgB8OY7ic3QSQw6mENCf2SHDaGuEJo+o
 rPLA==
X-Gm-Message-State: APuU4Z8gUwIriinOAAUzlZcOb5tucF4Sj6keh3OVgQLGR9ZB40TFA8+W
 ba/V1A4mPNT4lmLU2iF6RpkABC8FmDfgVJaj3z49cqUPoknVi24vgkAnBsRsIEuJw1XgjQDERxL
 pfIKWB2rRhtCBNW/1J5CaBRczOQVkK9CBJTMieorkVBk2pnc91U5JZEgo32T96UOpH9h0Hnc=
X-Gm-Gg: AZFdTZdQVNoaUfuAUjG7o6vJ4NmM5Fx6kGNU1FhFfv70WEDOF5LXBFc8Ds0DBkUXBL/
 HS3gqIfzy6w87K50aa9GgAT8l1xuf5Tg38GMNfDLmNKrqpFnDDTjyxv+qnqoY3by7NKjAiVqA+g
 5+bgMO0FtzYjxVRli+lSENCikCL7oCFXUjU30CtHVDpSI6HU54GS8227ITu9uVBgU38vquPhCVp
 WCAYAVpVYMu0UqlvLr3ujjoXmmZ3QVDxMUzsiK3vpGvLysXOHPG0C9vUAvwCyMmHZqjZvskdBKb
 ZObFk7pxtFiQbfyT1AEghIGloRh4I4bgGbUzlVA1awHrWYOxfVUklA3biCAblwjswRkJzN/PDFf
 jTNeNUhZXABgpQcER70ljqMhLSaxpJW/EV25lWws3bxe2LlGFDbmYvztNX+ATK7Z0bnS5m4Wa+m
 3+5Kx5/r6qXS7fOZViBLQbcjhNKMB3+SiZ+XfA8uf0hgNgzzilxDTUXfIfKxwG6etcLFH9RnUtl
 FeU
X-Received: by 2002:a05:7022:299:10b0:1b5:7329:90a8 with SMTP id
 a92af1059eb24-1b57329918fmr24153864c88.38.1796058016394; 
 Mon, 30 Nov 2026 09:00:16 -0800 (PST)
X-Received: by 2002:a05:7022:299:10b0:1b5:7329:90a8 with SMTP id
 a92af1059eb24-1b57329918fmr24153809c88.38.1796058015653; 
 Mon, 30 Nov 2026 09:00:15 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm128939534c88.9.2026.11.30.09.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:00:14 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:29:44 +0530
Subject: [PATCH v11 3/7] arm: snapdragon: Add CONFIG_QCOM_SNAGBOOT_MODE option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-snagboot-v11-3-913401c07698@oss.qualcomm.com>
References: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
In-Reply-To: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>,
 Hongyang Zhao <hongyang.zhao@thundersoft.com>,
 Linus Walleij <linusw@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057990; l=2090;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=HDT6nlNzMV60Nkj697eGdFKxp9miZYatOLk6bMiFlag=;
 b=W7svA3TUKyB+XrqEMydzr1xITpSvUb/v79fPJ3z9vvT44nn9cEoQ+8F3bu+BGFmRpd9NOLyVo
 JeNSnRVAK+jCiN30rjy66IXgyR4hBT5xAKrFkN6heW/S0N+4zKyHTNG
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX0YFP6KpTmMwB
 bRDIpLKc1RFjwJanzovy+ZRuf6cTaDmjWxEAiXwaVZnWp884AzPKXbaW6zRUKSwX5Jv7ShWX/XK
 gc+uOwJraKrSXbFKDwVFiQe3bVrYUtamMVpHY9amKg4KcX1eQg3/VO8cKXkN74IZQlT+dS2NrU+
 /MXlO5FN598b0r7p0C2r7zcIkPfBTrmKFiqCOm4Xc4yMi3vpAZuN+nnKjwPCg0dUN68TJTe+wwM
 YjTwcpZFKMSCqbpGYOutm7O0xZ8Z6pQ5DBImDmdkMjMB1zNHI36BbljmvBesK0O24awFalV11mt
 KIDENDyFwIc/YkKvtMKZfk0+oXWJxpCIVXuBZaxyKOev3XDX7J0bSlwizVWjRc196NwQJoWwTjR
 3GTeAFG3WX4vNSrmc9QTAg/+RJ73dPB2ETCSXh/tT4VrIIVY3hPF7lTIwHW+v+5eAI+SxixaGi2
 hYNf6iHi+lPqKzfH++g==
X-Proofpoint-ORIG-GUID: n6i_pWVEzj9t7kNV1Q79tBfQ7VJt7m1O
X-Proofpoint-GUID: n6i_pWVEzj9t7kNV1Q79tBfQ7VJt7m1O
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0daba1 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ISFvD8blF_amzRDVKuIA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX5Rnh+c8w/G4n
 ETfvf6Qrmeg01shWcPnsOIkfNl/6/CTWBGLEp6c4hUxrhNJqhmDuVFLXOoLJFEUwtNax9taqGY9
 c+qt2IGYDax8p3Ri2hF5Wq1WU3Ih4I8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CONFIG_QCOM_SNAGBOOT_MODE to enable snagboot mode on Qualcomm
platforms. This config automatically selects the required dependencies
for Snagboot mode.

Add QCOM_BOOT0_SNAGBOOT_MODE as a hidden boot0.h config, selected
automatically by QCOM_SNAGBOOT_MODE. This boot0.h config is for
disabling MMU at the start of U-Boot execution.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v10:
- Depend on ENV_IS_DEFAULT instead of selecting ENV_IS_NOWHERE and
  depending on !ENV_IS_IN_SCSI
- Drop depends on COUNTER_FREQUENCY != 0
- Drop depends on TEXT_BASE != 0x0
- Drop depends on !PSCI_RESET and !SAVE_PREV_BL_INITRAMFS_START_ADDR

Changes in v9:
- Remove depends on !IOMMU from QCOM_SNAGBOOT_MODE

Changes in v7:
- No changes

Changes in v5:
- Made QCOM_BOOT0_SNAGBOOT_MODE dependent on QCOM_SNAGBOOT_MODE so
  it is not exposed to users
- Add dependencies for QCOM_SNAGBOOT_MODE explicitly as "depends"

Changes in v4:
- Renamed QCOM_SNAGBOOT_SUPPORT to QCOM_SNAGBOOT_MODE
- Added QCOM_BOOT0_SNAGBOOT_MODE for boot0.h which gets selected by
  QCOM_SNAGBOOT_MODE
- Document the platform-specific requirements and configs that must be
  disabled in snagboot mode.

Changes in v3:
- Newly introduced in v3
---
 arch/arm/mach-snapdragon/Kconfig | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
index 2c182c7b974..2c6fd78a186 100644
--- a/arch/arm/mach-snapdragon/Kconfig
+++ b/arch/arm/mach-snapdragon/Kconfig
@@ -90,4 +90,18 @@ config QCOM_EL2_GUNYAH_EXIT_SUPPORT
 
 endchoice
 
+config QCOM_BOOT0_SNAGBOOT_MODE
+	bool
+	depends on QCOM_SNAGBOOT_MODE
+
+config QCOM_SNAGBOOT_MODE
+	bool "Build U-Boot for Snagboot mode loading"
+	select QCOM_BOOT0_SNAGBOOT_MODE
+	select ENABLE_ARM_SOC_BOOT0_HOOK
+	select SKIP_RELOCATE
+	depends on ENV_IS_DEFAULT
+	help
+	  Build U-Boot to be loaded in Snagboot mode on Qualcomm platforms
+	  for device/factory provisioning using fastboot.
+
 endif

-- 
2.34.1

