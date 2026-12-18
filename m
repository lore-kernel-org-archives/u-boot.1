Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A70606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 05:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NZEF+NJC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ReyryuZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y08jU/59
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACF80410CB;
	Fri, 18 Dec 2026 05:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g3gFpAlD8nTj; Fri, 18 Dec 2026 05:55:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5168C410D5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797573358;
	b=NPgv1Ml3feSDWwU3v01YyFY7Y4evO2BWwiwiQ6Lmb1ThdU6Rnn6HgJ+TjejXJEGCBk+O
	 nRv1TbP9WFjupBRBwnErTW8me3gBsja3vX6p8Z3VhYKnwQ4FmVEw+s+LDkr0m92gZ/JN+
	 yskkmfMcmjy7HCrz4SSWPM1J5VsLxgurFpf5EcK/bN789X61DPhcYnntPSKDlmrG/bURD
	 /ePA66dEjnmxDd1leAzotQPueOkPTP1R7ExxzSYonM9eKKVhRCIDHhsb0e9gkICQY3s9Z
	 m8/6/63v5nNBl2NUlE5u0wfLk5hl33Rh3Lr9LICnyBBrjkJCiuqBn8HmTP0gDQmKmvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797573358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2hRzX692zT6/npshJw/jy1QQpKxaObBJo3ukFGbdUbE=;
	b=SInZj9fxwn9ahoT+i97KxQn+UqfVXV8w1yfb3uxKAfyofFejPQFDogChV64Q514B/aks
	 D2s/146NKJi8aSJSw/jrNRC9PqAXhTDDSttaoFyVsqYgXgcWmGX0JYF8GXZkX9S/MGT/a
	 niP8if5f0QLw3lT5djDD92LquVBu0okc/9fE83olpDLVSAGp6TXsGmOKVon15ptVIXCNl
	 troOF+BTRQZNtiRJTZvvr1bbdXmjAvPL+DEoWgs7aLhWkQUcqc9JrXxmdqs6OHSsw21Xf
	 QXSw8ygRPQc6zbM3RhvZG7ueFlfmMZX5hbTSYP5skcumsmKFefj2w0IFBYXdS3WVY3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ReyryuZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y08jU/59";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797573358;
	bh=2hRzX692zT6/npshJw/jy1QQpKxaObBJo3ukFGbdUbE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NZEF+NJCEg8cxo9iP5tEroc2DxIT/mNA7Cg7A0XSfSPJzbRn1akncUzUkeaZzK6b5
	 MHSnNhdsxnFFfPttkCTcfehJXJ2kT108DSQUFZBwL92GnhQh70Hb1sM9QoaUflkrz7
	 C9WOXKrL5btnGmVoWtkYaZOZayFrQ+waA/pTp52Fns2vXHIAe+qE3eClFnfCQwBbMs
	 F+ZEdXqM4WIdU6CnmX21qCo6FAsdk1hukIyjHaUjSNAOVIwzLJeeRbOOXpWl2uS1ZA
	 XjetTYKWGjv1wYdYem4XeArAP+D8xWDc5xX7J6ZuECUzVltI9Uh3NJ/EpxFxAQ/jOp
	 PzjIVC2660zWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5168C410D5;
	Fri, 18 Dec 2026 05:55:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 96A611BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 84FF1410C4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z4_U824N-OJe for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 05:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1559641097
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=vandhiadevan.karunamoorthy@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ReyryuZv; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Y08jU/59
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1559641097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:55 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3bMND1483481
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2hRzX692zT6/npshJw/jy1QQpKxaObBJo3ukFGbdUbE=; b=ReyryuZvEhmvcwcr
 FpP4iDZfmRoQv6KKkvo34DXOg98Vp0uNuOJBVftfXaENOqvuAe5IdWVi4uLKzAXN
 GxQT2C7X3dh4LfKS0A26RikDCcSCj/kMP8i23ViAt6HuE7aghB/OXHb43KbOQ6iP
 XLkIMRpQ/f3WImL4U30Ip1vdFecOwQeeFb3NEwCPRHP4bf0R1jmfkOvEr9fxypky
 YO6LualVdP6PPBxZrW9nRN5y3dxq6qTUBsJjh9R4UN+ZF9MRrgbBGq4yJ6sq8pMD
 /a2ch74NbEHxFkCstaSJuJmNNCVQSSxJRUJGWR+e/hSyIuVSGwpvbaHXbTzt0u8y
 vw9X3w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aa3ay-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:54 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f04580de55so12743365ad.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 21:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797573353; x=1798178153;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2hRzX692zT6/npshJw/jy1QQpKxaObBJo3ukFGbdUbE=;
 b=Y08jU/59cyCa7ev/5SvtwH4k0XLM1206lMhvX1NgtG4UxSFHDEQ1xVLq2ul+LMpMC7
 6LPcSGCz+yb2EF2OxTggg4OwJAIIhMKuv+kA6R/PmkrjG+vkJlZyKKWSkakPwPtYECjF
 KyeIAzZd9hILllg8hDnKPpJVOPonG2GqoKiM1jl0kFdaviUvI6b2iXof4YyRcXqlkg0a
 nQb1ZpIpzixLraHlevzAwuK83ZaRozlKtH/atl7ia1Gv+ihGn0HOGBpkYmWSh26rFxFw
 WXd6dK4djMeSR0Aiw5uZd40SJ6I9+Mfw2ogIxvQVYvXBS4U7gXfa205pOhmqghHl42BZ
 qgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797573353; x=1798178153;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2hRzX692zT6/npshJw/jy1QQpKxaObBJo3ukFGbdUbE=;
 b=xJNYlsWhxhOqlU/TsYN0qkjVDljyjK1nKrjj+NW75C/7nXAFt9V1bGVZT2BZj32DS3
 Q2zMPyDi3H+r4f5gm0dFXbJIsSV/ZUDSeFwSXp1EmbNIcISEAFl42iHXigVrFiXtswIh
 jLb11kxEE0DS6mAY6HqJMN51T+EiM7+aYJSSsyCc8f1Mpdrrmp34mz/kRFG5zFpNNWVs
 FeKibkrbu1zNjUlcAwu6KoPpdm8Xu2nFFsvkTxScjaBN7/Bd/aQXdX3AV9gomuz5s15A
 0NPcaRbm98EqWatX0FSrX3ugmLJikM97QVj2Z2fpqRskzvOnsMLN5kuJzb9a26WJ1j4N
 cKow==
X-Forwarded-Encrypted: i=1;
 AL+hErFrc2R5bK1TTYey1LyIBDjvpnJpB6uWfMPmwDLVtFhbXYA8k3w9rgPbBFBn2CHUT9ys2xyUZPs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEU//GvSTGkn9Duo2U93BtUtkvAEIzYj+g/aql69ZJ72LMiHN3Y
 w5wccepXTzZUKzK3Ows+LmYhdeFTyHeyJkUaCZ6Hf9lLWsUCYRIyz4P8wxw3XKb8uYibrAk39CR
 0jxkcSp7IipYs4mGCefr8fql6UJ6nE74XIk4gyBZBqxAfa0RrplViuQfrEnRSLY7hiun+p+o=
X-Gm-Gg: AZFdTZf7R03/xlxvIDuCJ9s59FptJBSCUUcx+HDpsjtRnuu+b31WbVjJoAKY8/bALCO
 ywOcmil9Ff7nyREkYPWZgilF2Yul4tWtvSDVfVtxWJkYu1A45IX9wSnGGUa3EBfj83zCUmC83et
 n3FGgro4uaCCab2S2oSxAE8SHgyjECJqOpN7D291G2AtHFLVXgIBywLtCJeORmOqexr4oNuup/r
 KvqJ70KX6c5XW6CtNbbqDAlJXG18zV36z8gbRL2Bp9HHEXoMMNItpYIvHNGOspUGYn01Y6R4J/p
 qGpI5pk4m19RmCygrDve4wnmz/AygW7RAFV35+TMIgYOf3lqGmAf823S7V+YEH8xd57wmM+16FR
 fj9gZm3GMcAbuWoNipY9y14fUW0ZBREp2P31/0C2pAOiHfudyU8u+9GxgiJbvx9lzkoyuZLWBS4
 PAQZv8bccTzzB9dlwP3VmnmuVl7B1rmIkzOXl69Rr1+ES6Oiz+LqFtOtSq3jxB6XMBvr67wG7xP
 otnRrzMlcJTxyNxuaO4ZwJ4cI0=
X-Received: by 2002:a17:903:2350:b0:2f5:3d6:8756 with SMTP id
 d9443c01a7336-2f548ed8e96mr40791325ad.51.1797573353398; 
 Thu, 17 Dec 2026 21:55:53 -0800 (PST)
X-Received: by 2002:a17:903:2350:b0:2f5:3d6:8756 with SMTP id
 d9443c01a7336-2f548ed8e96mr40791095ad.51.1797573352827; 
 Thu, 17 Dec 2026 21:55:52 -0800 (PST)
Received: from hu-vkarunam-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a59c3esm87496785ad.35.2026.12.17.21.55.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 21:55:52 -0800 (PST)
From: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:25:38 +0530
Subject: [PATCH 3/3] doc: qcom: rdp: describe booting from eMMC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-ipq9574-mmc-bootstd-v1-3-c19a0aea5136@oss.qualcomm.com>
References: <20261218-ipq9574-mmc-bootstd-v1-0-c19a0aea5136@oss.qualcomm.com>
In-Reply-To: <20261218-ipq9574-mmc-bootstd-v1-0-c19a0aea5136@oss.qualcomm.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797573337; l=2355;
 i=vandhiadevan.karunamoorthy@oss.qualcomm.com; s=20260817;
 h=from:subject:message-id; bh=3P5JGStH+xW1m+JmF1gL0Sz9pTc2S9gQolOPe1GfQBE=;
 b=aowHyNkPd3zjQSnmXWwOkchxZklLjZsCG8kePxEbhihcIxvK5kYvfTYetyV7RCppxAnco0pMZ
 lixby8NpOnMBPFX+Sqw9+l5uZXyihVubqvpp91SFCKCqrPxCscgWfBM
X-Developer-Key: i=vandhiadevan.karunamoorthy@oss.qualcomm.com; a=ed25519;
 pk=2EVV7DmKqYX4wxSlXPB5QBt44JjomLlz/wTW2AL4H6I=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24caea cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qC_FGOx9AAAA:8 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=oqafvrBjCkoHRXw-RO0A:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXxRJ028pH1URl
 LUGzDeniPNgNDJciSZslnIbpKs6oeg3Zc9Fa+xuvR0b8St5DT4v6cs6i/45Wy6NunxySFhV1qgl
 OjeKDwhcxeuGVU3dmZSDq+IcpFALXQA=
X-Proofpoint-GUID: CASvb_Lai8I_2zHUCkHIw-QKN4b3M57E
X-Proofpoint-ORIG-GUID: CASvb_Lai8I_2zHUCkHIw-QKN4b3M57E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX4tTl0CoNUMrn
 YtnP5axU+bBHcl5QMqJc9ei8qG9upWLFU2DBdjKKVW2EKIPwcikZvaLWl19wQkt2zyy1V6O/ZAJ
 NNnqCp6FyBbvVHx7srKQhxyHJYDTaMo2XE4NHaoURq9AMRAnJX0bSV+z0vxcaKkJc85cXkAR5xt
 3Vdvv5/WYUxAoSDd5M5iSGE3eirpb+0lXX+PKWb/Nu2XHKyB40iAfe3QFpf6y8BhouNqp6vQpuJ
 gOnMuey4Bs2XuHstnLh0mkoZiuQG4PC0fIxpFDgdGx7LaV+RAQkI/EU5TrTCA/1AQPe3HnUglu/
 30FoDFgLanSwM80f/pAiQz2NL6lNKKhFuL6Cn1y3JLAsb9dBH+rHyWE3pu1pNT7I9R8+dS+ZNvr
 25MW/ZrkduU+a14M8CUI1Pj8fMUObOZUFW1ImJ9c2djGPlVeiVyBpDVk+i8NXzhe+aj6xoslW5o
 Xwbkv8jRRa5gB/IEu3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The eMMC defconfig for the IPQ9574 RDPs boots through standard boot with
the script and extlinux boot methods, and keeps its environment in a
dedicated partition. Document the partitions it expects, what happens
when the environment partition is missing, and how to list the boot
flows that were found.

Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
---
 doc/board/qualcomm/rdp.rst | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/doc/board/qualcomm/rdp.rst b/doc/board/qualcomm/rdp.rst
index 4e63fe624b8..1260c3321a4 100644
--- a/doc/board/qualcomm/rdp.rst
+++ b/doc/board/qualcomm/rdp.rst
@@ -55,5 +55,32 @@ U-Boot should be running after a reboot (``reset``).
 	Note that the support added is very basic. Restoring the original U-Boot
 	on boards with older version of the software requires a debugger.
 
+Booting from eMMC
+-----------------
+Like ``qcom_defconfig``, ``qcom_ipq9574_mmc_defconfig`` uses standard boot (see
+:doc:`../../develop/bootstd/overview`) and runs ``bootflow scan -lb`` by default.
+It has no EFI loader, so the script and extlinux boot methods are used. On the
+eMMC, the following is expected:
+
+* a ``0:APPSBLENV`` partition, at least ``CONFIG_ENV_SIZE`` (0x40000) bytes
+  large, which holds the environment. If neither it nor a partition with the
+  U-Boot environment type GUID is found, the environment is accessed at
+  ``CONFIG_ENV_OFFSET`` (0), where the partition table is located, so ``saveenv``
+  would overwrite the partition table.
+* a FAT partition with the *legacy BIOS bootable* attribute set, holding a
+  ``boot.scr`` script or an ``extlinux/extlinux.conf`` file and the kernel image.
+  If any partition has this attribute, only those partitions are scanned,
+  otherwise only the first partition is.
+
+The root filesystem is selected by the boot script or the extlinux configuration,
+for example with ``root=PARTUUID=<uuid>`` on the kernel command line. The UUID of
+a partition is shown by::
+
+  IPQ9574# part list mmc 0
+
+To see which boot flows were found::
+
+  IPQ9574# bootflow scan -l
+
 .. _elftombn.py: https://git.codelinaro.org/clo/qsdk/oss/system/tools/meta/-/tree/NHSS.QSDK.13.0.5.r2/scripts?ref_type=heads
 .. _edl: https://github.com/bkerler/edl

-- 
2.34.1

