Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD92606A688
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 02:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KUkqKWbD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLSJRZj6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rc17XIQ5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF747406A8;
	Sun,  6 Dec 2026 02:24:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RWCE3xxKoTEx; Sun,  6 Dec 2026 02:24:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C49A54069B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796523878;
	b=eMYgS8sWxioMQGzr25hIAIIUNXvgnlUwXkUGYsz234L50Hat2cc5ns+24gapMYi56PS4
	 MUySMN376UocEGRMMOFGWRAQPaggHaIgn0oKnIj1cDZZfCVsxD+SAziMbJ+NnQ3Ax88gO
	 JH7haubnSTYRopk0YjuCz0zwpfpva3QnpZwYfr9fdySqrbOGmXayFT0j2l30/aahJwteZ
	 bkiz5hJXoFfRapOMY3WwiH2z3woktaakB4rEOm6nsprT0zTebqsp5WMh87C57trmVcV7+
	 rKN7hQo/qzbD6NJLKIsZ38NiifBsRk8s+oVocoWFvXZ1nSBdbEqT9eyN8SIzS/zq9tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796523878;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xjI50x7tGodOhIjVcvLmcI2ru85dNMzWGlyeXRLNMG4=;
	b=kFO7yiuKvAMy0echGu77PYoL5L6hk7DKPCR3A+8E8+QzzIumm1BbouDcDN3sC2aZdZT5
	 AT7N1rv9vIQxtLZeHcO05ODBK6FJFhLt1yS0YIST56b6oDjIrAI8Stq5YQNXpPOYw23d/
	 di81swrgiH+lYgKCBMSXfsRQ1LvETfP/D4bYuPqD7DIvHircqMm3lcT7hxA9DM8yP88PY
	 YIHvXJ6vbUNCCwyXtSabLYK2WtmvwwNYt8gDigTRYUYPks9ZZ1Q3Ix6KNbuAcz/Cqx5KO
	 3J7NuMCLADQC4Qf6gZqdPplGuHWQNB9Yx2uHiOkBQeq6eM83KAzTu5RvJZacrupCxmw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796523877;
	bh=xjI50x7tGodOhIjVcvLmcI2ru85dNMzWGlyeXRLNMG4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KUkqKWbDvHYDJGGl10ldUmu8PJQCaItgKx3oKVk7ZUOlPxu77gjMqvZ0qZODibGdr
	 YVp0SaNALQW6AAL455QxqWrEFSvvO3IOPeO/Uqr+Z2L9lw0ssz0K4WKGIYZRCp1qcD
	 KkbAD1xEk4K+VIcU5QoPk1kCJfakvhJhyFZzDvzeOt13vTJfRC2CBbHOzJI0hhMrA8
	 WoDIv2B0CTPV9n6kdbthh33UcvIv43plm5zN4vtiG9JwRgSxRYckG26BGTt2i7qfOx
	 YM7pOPSwHa4mdwNlOa7tSvo67y7JlT+VtR0mxtGz8O7vk1U3nLT67JfAaxcy90FsLd
	 0LQunaoQhxKWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C49A54069B;
	Sun,  6 Dec 2026 02:24:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FD6936A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:24:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5D5ED80DD6
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:24:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fcryBD3pM5Bl for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 02:24:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7AC9D80DCA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=HLSJRZj6; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Rc17XIQ5
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7AC9D80DCA
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:24:33 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5NZoDR4047224
 for <u-boot@lists.u-boot-project.org>; Sun, 6 Dec 2026 02:24:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xjI50x7tGodOhIjVcvLmcI2ru85dNMzWGlyeXRLNMG4=; b=HLSJRZj6N9ZooYrp
 aiCOp7nh84N6xYzqY3IxwreuDgotcctdwB11F4vkWRCdL7omJ4FNwyRKyJeXAUWE
 svF7hSyHz7H13GOGm1N4oNL2bpcUJYvh3ucX8MWhQLA7FpG4dsL/fG/FBOE/yEsH
 YaXoQUlqyZYsJzUrS3DiB+tX4QH/x8uoZwtKoMYi5ENwvU2y7FWX+6A3Gln6ft/M
 iRWEVgIsZy/9MV8LBqkn3EdYf3qzSguKIj7cywVruDriY0LT5CeJrq+SDFtkakWU
 RLM/OyO+BNJPMhTqIWKu/4N8RQcwPqh3MtAvMaxaSTDH7elsEgHDZGYNMAMdj2K5
 akrooA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh2n2n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 02:24:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38531c1a566so6627111eec.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 18:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796523872; x=1797128672;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xjI50x7tGodOhIjVcvLmcI2ru85dNMzWGlyeXRLNMG4=;
 b=Rc17XIQ5PyGAbhM5LbEu+sxs9t+NCI0MdECd7Z56tcF24/iSj1PPhy/J2UVM4ylP2E
 wZnV32Qjuoha4KybGDW/3+QCa7NVD5LD+XbqgkC82Z0y8nW/aPrlYAIdd7BYAKpqBc1P
 NBYTrwsE88ngpaaLXpXdaClIW7nMNN/24rLs0B2syTkdYK1jTP6KdabLVqvY1m/sX1RC
 wCF9Maon28wbNK5d/9t+D+pgEeKAXyOEzZDuu9AKaYrzMY57FHk1iduwM70UyddQoKvr
 6JDktE1PXcrJ8GgNLas/1OaNuTHOq5wO5W93iLrFX2ioi6r4o4o1uWRioCPKnmEKe+wT
 +TPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796523872; x=1797128672;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xjI50x7tGodOhIjVcvLmcI2ru85dNMzWGlyeXRLNMG4=;
 b=YsMxR0o6PxiCqRCfINZyZg7TlXnuiIHga12qIhRdrz0e5+90YspvtSIoLnQLCPykJf
 /iAUIrtl67mXsnMKJJLY90LQvTZK7QRCIh8idu89rSFOocfWDD0dQz/qa6FXIRq+jsHU
 zxP407603SJ6dHThBggO7WO2gcgKqzRI63grLsbD0Hp5dM1Y5rTHwRhPFK8m5ntsD9hK
 oj9XKltv+eCI/skUIoNxzDdk8f1jmruvkncGgWSSBJM7oRXXmRrV7YbUg75Mf73nosFq
 szZLEdcQvn/QOHKC1yf7QL2BjX6CD0ZOJj+l2CJfwYx9SEKkKiGZmQEmonvAG4sA1khI
 3C8g==
X-Forwarded-Encrypted: i=1;
 AL+hErEQlBegZuiHCAwgKuKBUZbkogTm0EDE4A4vkJO42pKcnsVp0w+D97IOEJR3aPJMM/yBv+BpVV0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGTq7C7AinRFmQnD986IUH4h5RoVY5Jme3gvblYtIZ+zBBmMlm4
 r0+EJeRqSkXCX/ZpHF9kATdv+fwgXac69cO87Sk32kbSH4aOJSwSL23QBscWw0tF0DwpKfrtgZQ
 l6iSwIbZ4REuOKZ+1xWyUNiDUPqIjPcCjzCJXrwVdaQt6ZkgI387bEWA/ilP8rPLvBhM+D1w=
X-Gm-Gg: AZFdTZeqCf6CQy3iYPclhWoDkxelYrOSPV64tFLbZjYfYl0YC/c/x5f4K4/OufkEuUY
 widA0ExMNQrG4cna9chK3GEx+SOzv0DtgMKl54ZnS9oNoBYmhiE8lgDxAoIARuzTTEqpxhyvLNm
 SYER5plSuLYufOe9QcrGnFrD+H3VVazAZVQpw6hs/FtKEfflhQIta3hIOOQ0UVaYMb3FMpbUUyG
 3KkACMnTN/fYonCICHmhPnCjI2WFbzWeoEO30YyUAUvlBeAUJw+dfbkLnIXdXY4CL7jaOQTvLVG
 CA1JIef44OovytwczM27UMcrN+SUvBL5MlFaZblBUI+TtmT1glqbVmAf+0WRO00yM3pMr0emEFm
 Ub2XddIjW9qOD5WsgosKOfOh7UmCAWpvkhiTLWh4g+qoTa2I2Em9TbvW/wf4TAVagLfZ1lj2S+X
 sHOFmQxGzwVQ8Q
X-Received: by 2002:a05:7301:1604:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-38752130265mr6936822eec.25.1796523871510; 
 Sat, 05 Dec 2026 18:24:31 -0800 (PST)
X-Received: by 2002:a05:7301:1604:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-38752130265mr6936805eec.25.1796523870950; 
 Sat, 05 Dec 2026 18:24:30 -0800 (PST)
Received: from [192.168.29.107] ([49.37.193.185])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bb368sm37395435eec.10.2026.12.05.18.24.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 18:24:30 -0800 (PST)
Message-ID: <9bf23a33-14d0-4d7e-812d-823ad98e5ff4@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 07:54:20 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 9/9] spl: ufs: add partition-based U-Boot loading
 support
To: Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Bhupesh Sharma <bhupesh.linux@gmail.com>,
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
 Daniel Golle <daniel@makrotopia.org>
References: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
 <20261019-spl_ufs-v4-9-61432d0b258c@oss.qualcomm.com>
 <e9095e7f-61ed-4fd4-a116-844b3c563170@linaro.org>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <e9095e7f-61ed-4fd4-a116-844b3c563170@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwOSBTYWx0ZWRfXwrjcmZVZOXT5
 /MoSC1v56/sLUs637OvEAOyz2L0KUAMFSzMYibS+ItyTnHDfVcyQiisHM2hm01jmw/1MDmCVftN
 dYmQ5irEdY2RPkQ4lt860iac9T1XH5/EGf2nspSFsxGi8NEdrSnYZUP5tTR5Vm7B70i2Dq2wJCJ
 z5LsWm420C8qpTfkB/0Z/x3F04thKzJOrm2aHzBGzcjwaZYC2hP8Nzbmr+UBjf3H6HUCdm9/87G
 Nb+ECMU4VPAOO9zLMATzo1XSk6Qra+Kggt99WVazeR67Skd/rHFjQuGJAnhF55USikpF3Vjdcd0
 RAisymuRoSmYej/2cry5kVgh9vpY189KR/Qy2Jj6xCj/0yAvph6B8aDsl8T9tS2Eh3Txxx1EHyM
 3HpF9s4lRnudsqZHhqsilHtXLKtgQecSj028funONYL2vM4mb1gqz+OBx7lWbGeDlNtu465sQh/
 iPMIbc2C3h2R5MuT5bw==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b14c760 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=sOjuBiCVNkJtcKUikF57GA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=icwQTL8dgX-Lz16Vs9YA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: OrBihs8gJBGDU6QPYoz9YFqCMBYKRd51
X-Proofpoint-GUID: OrBihs8gJBGDU6QPYoz9YFqCMBYKRd51
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwOSBTYWx0ZWRfX20E7zwudedb6
 CVx+f7rKGZO1TjFEGf302xwQN3BjkMWngl/v9bcrhdq3VGmrymp98j1I6oC9mnSlPlDT6Wt8vv3
 ErxP3MBh8CNgoUrZjm3//LEeZrJ6jaU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060009
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 10/20/2026 2:26 PM, Neil Armstrong wrote:
> On 10/19/26 12:49, Balaji Selvanathan wrote:
>> Refactor spl_ufs.c to support loading U-Boot either from a raw
>> sector offset or from a named/numbered partition, controlled by
>> the Kconfig choice introduced in the previous commit.
>>
>> The monolithic spl_ufs_load_image() is split into helper functions:
>> ufs_load_image_raw_sector() handles sector-based loading, and
>> ufs_load_image_raw_partition() resolves the target sector by looking
>> up a partition name first, falling back to partition number. A new
>> exported spl_ufs_load() function drives the boot-mode switch and
>> can be reused by other callers. A weak spl_ufs_boot_mode() hook
>> allows board code to override the default raw boot mode.
>>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - No changes
>>
>> Changes in v3:
>> - Renamed h_spl_load_read to spl_ufs_load_read
>> - Simplified partition selection logic in ufs_load_image_raw_partition
>>
>> Changes in v2:
>> - Refactored the codes in common/spl/spl_ufs.c to use helper functions
>>    to make the codes readable and clear
>> ---
>>   common/spl/spl_ufs.c | 153 
>> ++++++++++++++++++++++++++++++++++++++++++++-------
>>   1 file changed, 134 insertions(+), 19 deletions(-)
>>
>> diff --git a/common/spl/spl_ufs.c b/common/spl/spl_ufs.c
>> index cef1843f40f..dc871d0f22f 100644
>> --- a/common/spl/spl_ufs.c
>> +++ b/common/spl/spl_ufs.c
>> @@ -3,15 +3,19 @@
>>    * (C) Copyright 2025 Alexey Charkov <alchark@gmail.com>
>>    */
>>   +#include <dm.h>
>> +#include <log.h>
>>   #include <spl.h>
>>   #include <spl_load.h>
>>   #include <scsi.h>
>> -#include <errno.h>
>> -#include <image.h>
>> +#include <part.h>
>> +#include <blk.h>
>>   #include <linux/compiler.h>
>> -#include <log.h>
>> +#include <errno.h>
>>   -static ulong spl_ufs_load_read(struct spl_load_info *load, ulong 
>> off, ulong size, void *buf)
>> +/* Block read callback for spl_load framework */
>> +static ulong spl_ufs_load_read(struct spl_load_info *load, ulong off,
>> +                   ulong size, void *buf)
>>   {
>>       struct blk_desc *bd = load->priv;
>>       lbaint_t sector = off >> bd->log2blksz;
>> @@ -20,30 +24,141 @@ static ulong spl_ufs_load_read(struct 
>> spl_load_info *load, ulong off, ulong size
>>       return blk_dread(bd, sector, count, buf) << bd->log2blksz;
>>   }
>>   -static int spl_ufs_load_image(struct spl_image_info *spl_image,
>> -                  struct spl_boot_device *bootdev)
>> +/* Load image from raw sector */
>> +static int ufs_load_image_raw_sector(struct spl_image_info *spl_image,
>> +                     struct spl_boot_device *bootdev,
>> +                     struct blk_desc *bd,
>> +                     unsigned long sector)
>>   {
>> -    unsigned long sector = CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR;
>> -    int devnum = CONFIG_SPL_UFS_RAW_U_BOOT_DEVNUM;
>>       struct spl_load_info load;
>> +    int ret;
>> +
>> +    debug("spl: ufs: loading from sector 0x%lx\n", sector);
>> +
>> +    spl_load_init(&load, spl_ufs_load_read, bd, bd->blksz);
>> +    ret = spl_load(spl_image, bootdev, &load, 0, sector << 
>> bd->log2blksz);
>> +
>> +    if (ret) {
>> +        printf("%s: ufs block read error\n", __func__);
>> +        log_debug("(error=%d)\n", ret);
>> +        return ret;
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>> +/* Find and load from partition */
>> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION
>> +static int ufs_load_image_raw_partition(struct spl_image_info 
>> *spl_image,
>> +                    struct spl_boot_device *bootdev,
>> +                    struct blk_desc *bd)
>> +{
>> +    struct disk_partition part_info;
>> +    int ret = -ENOENT;
>> +
>> +    /* Try partition name first if configured */
>> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME
>> +    if (strlen(CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME) > 0) {
>> +        debug("spl: ufs: trying partition name '%s'\n",
>> +              CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME);
>> +        ret = part_get_info_by_name(bd,
>> + CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
>> +                        &part_info);
>> +        if (ret >= 0)
>> +            debug("spl: ufs: found partition '%s' at 0x%lx\n",
>> +                  CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
>> +                  (ulong)part_info.start);
>> +        else
>> +            debug("spl: ufs: partition name not found: %d\n", ret);
>> +    }
>> +#endif
>> +
>> +    /* Fall back to partition number if name lookup failed */
>> +    if (ret < 0 && 
>> IS_ENABLED(CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM)) {
>> +        debug("spl: ufs: trying partition number %d\n",
>> +              CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM);
>> +        ret = part_get_info(bd, 
>> CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
>> +                    &part_info);
>> +        if (ret >= 0)
>> +            debug("spl: ufs: found partition %d at 0x%lx\n",
>> +                  CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
>> +                  (ulong)part_info.start);
>> +        else
>> +            debug("spl: ufs: partition number not found: %d\n", ret);
>> +    }
>> +
>> +    if (ret >= 0)
>> +        return ufs_load_image_raw_sector(spl_image, bootdev, bd,
>> +                         part_info.start);
>> +
>> +    puts("spl: ufs: partition error\n");
>> +    return ret;
>> +}
>> +#endif /* CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION */
>> +
>> +u32 __weak spl_ufs_boot_mode(const u32 boot_device)
>> +{
>> +    return UFS_MODE_RAW;
>> +}
>> +
>> +int spl_ufs_load(struct spl_image_info *spl_image,
>> +         struct spl_boot_device *bootdev,
>> +         const char *filename)
>> +{
>> +    u32 boot_mode;
>> +    int ret = 0;
>> +    int devnum = CONFIG_SPL_UFS_RAW_U_BOOT_DEVNUM;
>>       struct blk_desc *bd;
>> -    int err;
>>   -    /* try to recognize storage devices immediately */
>> -    scsi_scan(false);
>> +    log_debug("spl: ufs: devnum=%d\n", devnum);
>> +
>> +    ret = scsi_scan(false);
>> +    if (ret) {
>> +        printf("spl: ufs: scsi scan failed: %d\n", ret);
>> +        return ret;
>> +    }
>> +
>>       bd = blk_get_devnum_by_uclass_id(UCLASS_SCSI, devnum);
>> -    if (!bd)
>> +    if (!bd) {
>> +        printf("spl: ufs: could not get device %d\n", devnum);
>>           return -ENODEV;
>> +    }
>>   -    spl_load_init(&load, spl_ufs_load_read, bd, bd->blksz);
>> -    err = spl_load(spl_image, bootdev, &load, 0, sector << 
>> bd->log2blksz);
>> -    if (err) {
>> -        puts("spl_ufs_load_image: ufs block read error\n");
>> -        log_debug("(error=%d)\n", err);
>> -        return err;
>> +    boot_mode = spl_ufs_boot_mode(bootdev->boot_device);
>> +    ret = -EINVAL;
>> +
>> +    switch (boot_mode) {
>> +    case UFS_MODE_RAW:
>> +        debug("spl: ufs: boot mode: raw\n");
>> +
>> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_SECTOR
>> +        ret = ufs_load_image_raw_sector(spl_image, bootdev, bd,
>> +                        CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR);
>> +        if (!ret)
>> +            return 0;
>> +#elif defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION)
>> +        ret = ufs_load_image_raw_partition(spl_image, bootdev, bd);
>> +        if (!ret)
>> +            return 0;
>> +#endif
>> +        break;
>> +    default:
>> +        puts("spl: ufs: wrong boot mode\n");
>
> What's the point of introducing the boot_mode logic with UFS_MODE_FS 
> and not
> implementing it ?
>
> Just drop spl_ufs_boot_mode, the defines and just stick with the 
> UFS_MODE_RAW
> by default and add support for that in a separate patches when needed by
> an implementation.

Right, UFS_MODE_FS is actually not required now. Have removed it in v5.

Regards,

Balaji

>
> Neil
>
>>       }
>>   -    return 0;
>> +    return ret;
>> +}
>> +
>> +/* SPL load image entry point */
>> +static int spl_ufs_load_image(struct spl_image_info *spl_image,
>> +                  struct spl_boot_device *bootdev)
>> +{
>> +    return spl_ufs_load(spl_image, bootdev,
>> +#ifdef CONFIG_SPL_FS_LOAD_PAYLOAD_NAME
>> +                CONFIG_SPL_FS_LOAD_PAYLOAD_NAME);
>> +#else
>> +                NULL);
>> +#endif
>>   }
>>     SPL_LOAD_IMAGE_METHOD("UFS", 0, BOOT_DEVICE_UFS, 
>> spl_ufs_load_image);
>>
>
