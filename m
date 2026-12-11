Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3B5606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ms/jtgBg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XK32hiic;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgZfxcyY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C36740AFC;
	Fri, 11 Dec 2026 11:51:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KRuTtaX-ZU0T; Fri, 11 Dec 2026 11:51:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 423DD40AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796989901;
	b=rE+uzv5XlZuhMyDv/0JWQJ8ML+HwBfH6ph7QBtu8EXNjE53vagNF3yF+36l3x1f20Cni
	 InIgo+NJIDWlXRRQnH+yV1mk9McW+TfUqTc+8CJQMEAbGE+5kM0t/QfsREB1rdHQMyPWt
	 gWIzoJCQc/CxlQKOWAonjBjlhh0N74eQZLMRCLmojF59DrgT4763/RC0YEaVCyusUfFgG
	 Qf6ZKrQUOdVlCasz0cZB1Rbem0SdXZpzFm0ihBpLEJm4MQL/1Up5HwLjfWccPWYwBd4ZY
	 XLYGYufijpFd+gI56FH0jS/kBRkZ73OTmsevgGVNiaOiXgdNtKOioRuGGmm5jnoDd5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796989901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2BGg7DZsBVPiLIs8qFtSXRPah50xuGo0YRhtvQ3hHt4=;
	b=Of5mJerCV48RSQ+Sk7sszQewU35pfHWkt6h+osSqqRAAa3XDA7e15QU+TrnKhTbZeQPN
	 KSyPpyLgvQVC5b2pNH9TIkkxrV1XhRPF0sfg/+fZoOGSdS/oCZ9ZvPdIdrNgWAj9HtdRF
	 inzQ+Y18epjmU4H7sM/FYA/EMA5vLMxzo2arZWDX1xKSQGYHOHanTCMzG+Ntt0ar6qk8s
	 Q6xN+xH+mAwUT3judjcW2c1FlnoIVgkhesug7NvafiDgRL8kui7mqCv8XiEU/iqaUHfGy
	 6UmWUnhScb13ItABDkTl69Af1MO6AZFuMM9VmVRgQFsMBBBFQs6BKY7zi5M8KlZvNeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796989901;
	bh=2BGg7DZsBVPiLIs8qFtSXRPah50xuGo0YRhtvQ3hHt4=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ms/jtgBgBy9m2LW30hMHbs2oznfLIt2UAoG+/MDCLTN4LiYYj7X6t05OCx5EDNle7
	 L8cJravMSplbOp0Tawfu/3qBNK42w9RRZCG/ljM34fEQymkXdhBCpq6/WCDV16INdu
	 JH3iWeSkpkSVbBMrFKXvbP0WGsYoaHyzsq2CzHEuL3EO8tzxqXF0M8Vw047PCFwmlC
	 p/iQJLWHn375rduiO7OZmGJhYFTNEOXjxy2GXZtVeSy5ziYGqWKyrRDhDzWYIpG2Xo
	 iNyZL2w7u6Kak8iP2nUfkaUi/bAX4Aywy+rus50p0x2B4M7QW2x9sY19CszA3LG9RO
	 oUsigEIBQlYRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 423DD40AEB;
	Fri, 11 Dec 2026 11:51:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 295A3426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:51:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0F894400CB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:51:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I5iP3og7eaN4 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:51:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9451340150
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=gurumoorthy.santhakumar@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=XK32hiic; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NgZfxcyY
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9451340150
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:51:36 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8qCxm3115205
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=2BGg7DZsBVPiLIs8qFtSXR
 Pah50xuGo0YRhtvQ3hHt4=; b=XK32hiicxeJMY7dWx3Y6cFntbTaXlXLmwiy6jD
 s1aVAh0FcJfF4A/FD+HE5f1dOtWHLTWHbMBOwcHP1U504ZkPBZtQPCcNoMk3n7dz
 6gkLti5/gqFCVMI+Q+pYJ0H7s/1ab8nN23d6vsJXAo93gg2RRWW8VS7gKMuRLen4
 oQ3+iQ+x56LnjUFBcqrb6wttiL+S3tynrqmIOXDpBvteBvzVEeHLp37dohEaj49X
 /R4eJJR1XzwI9QOwp9/dhsnXnAIeBAsFigWjag8ObKlzKpTWYwLwM4ZHvg90L1vW
 VGascWI5hGg94DfIwltq5Ytv1De/7pn0D1QVyGdj4Vm9U9Ww==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjv9c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:51:34 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5d5f48795so3191636c88.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796989894; x=1797594694;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2BGg7DZsBVPiLIs8qFtSXRPah50xuGo0YRhtvQ3hHt4=;
 b=NgZfxcyYJxhZtXKwIe9mAdEdNQDIbTHh22zdzC2rC+8+2IFG8ZLMmo6pS+8dQr+WsV
 0uYD1m3KPlCzv0/owMki/5+406Qu892M/X28hXM0Z6b0tuvEMY0QGOr+XOOTUpMfWkQA
 WMxan9RZYcH0htX23ryX0sJLAYzBxEFq/g2mtJ+3HdoTm/oPcCvalHTAzg7tjRL8j/6k
 HavY96Py5xWekP3BuTvROPiBbEPzJy/i2fGIgKGwp5T6w4bPfouFZYep4zmccdpZ5ffB
 UugiZyDsBhyzzcaF3+X7/ZZZ6oNV84NtUg2AN72ykkxhy0TAKKy7dgpmtUtAxo4ewEjk
 /e6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796989894; x=1797594694;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2BGg7DZsBVPiLIs8qFtSXRPah50xuGo0YRhtvQ3hHt4=;
 b=b2vJ5NOO//xjkfM85PT2ATKcWnSLlcDfjAjWwxnoHjx3yYVlcfjNm2oTJzD3v0dv0z
 6XHmuSPr/TQhxzI+zy0Yt2JLTA+CrlySdEAjpwcRlAvRjIEbX/K8smmdSkN+Wkawq6Jq
 hqHDWma1Q7EfMBOXgTOQyFwzpAHm/0uYmqIRrIc45uVoTEZ5mzxng5Lh2ox8QiZ58jQA
 1kyAI6AgxRHFE1UPrLcnFmOeBAgPsLrXsZhJjd9NEkZqrt7FYm7OmkiqM6Ele+R2NCSn
 fP2d8frl6C1oBwYU1m75qxiMzu/9IYtPfu8wtDKWSJVMDuAk0/Oq9oE1TFeoA2Lr3lHy
 CJ3g==
X-Gm-Message-State: APuU4Z8ISddCx4D7KQHGmxPDMmgSsvBgJORvxPdqq6O0O8Tj0rkJpJyG
 Z1yCb6iKWL2TtLsiTLsqCQrrEqxLwJ0+EXiiJNhXPifOLgfG7EjbyqaccOwN7TSINiCY8NNhjC0
 JCYGHXwNJ8JrwAKDYj+ZYJNa45bgeGTri4MtUpSR1/yCHUr5I6r8KT7Srp6PrQIzT+axctPH4eG
 mPcPQ=
X-Gm-Gg: AZFdTZdsdvNzwu9mdrJQDIJuM4kV4SjxrqFa9iAAiV/odALFtZNllHJuYCXtZ6bOQ5h
 Nfv3l8ew+/2P/G0pxLKlPYBCXPJzQYDdmBLKLhgD+NMNZ+jtPBIyDIzn7BzV6NIaUENom2YMnDQ
 ZmXcyyKWmcL2HOl72PjCh2vXUqmtwOpBLlQ+nIFPytXmxl9T+6v0meVcBOH8kshanlplbBYuL1D
 SZ0x7OM0kiHuYDkiDQo+ZVpr9YCX2lWM6DoG+fVdlX/2Dw406AjdBEjCwoQOWWw0oXfhReeZZud
 rI8AyWV4vzLy8/grz4/JTe5b05UQ0P9Dm9HwWoNLsRAQf0JasKZ3s84q3eJuJfOG7kxK1/gBtpa
 DSK2YpLav5ji5lM7KOKv6SzJ7Yll3oSPyn2mqWGxwR2goTh96ZnUGqIzMXoBxinLG1Q1Y4PeYNX
 yqHjQfbZ7mpWsWcbPPiI48qHWfJuZNmzftbN2I/5WQGNvqYW9nObGArbJuqou8BJdexLqWCbzpm
 h/O6iDkSE0=
X-Received: by 2002:a05:701a:cbe1:20b0:1b6:1867:858f with SMTP id
 a92af1059eb24-1b61867866bmr1068962c88.40.1796989893447; 
 Fri, 11 Dec 2026 03:51:33 -0800 (PST)
X-Received: by 2002:a05:701a:cbe1:20b0:1b6:1867:858f with SMTP id
 a92af1059eb24-1b61867866bmr1068927c88.40.1796989892882; 
 Fri, 11 Dec 2026 03:51:32 -0800 (PST)
Received: from hu-gsanthak-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618941205sm5383109c88.1.2026.12.11.03.51.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 03:51:32 -0800 (PST)
From: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:21:23 +0530
Subject: [PATCH] arm: armv7: set SCTLR.SPAN early in _start
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-armv7-sctlr-span-v1-1-de521d79f847@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIALrjG2sC/yWMQQ6CMBBFr0JmbWNpYjFexbho6xTGyEBmgJgQ7
 m6ry/fz39tBUQgVbs0OghspTVygPTWQhsA9GnoWBmedb529miDj1hlNy1uMzoFNztZdoo+djxa
 KNgtm+vyS98efdY0vTEvt1EcMiiZK4DTUaRLqic9jIIbj+AL6HO3YkgAAAA==
X-Change-ID: 20261208-armv7-sctlr-span-ff025b6b76b0
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX5+h+nw+F1fhr
 QyTOdXVszmb5V3+I2rZKCpyECtV7sl8moDBzY+nclgHmq98UTpHu3PpmypGWF4O6amm8a3xTMCM
 mPC+Tr/8UbO1TOU+XU1f+xNuUOBNq9UrYnAKYLHTTi3r/FkHdA25xsPOjcQdVYC4XBSt/ICK6XL
 73poRpQM8QUqLujY6tOL86Uiu0beMH1Im8IVXIpZLnWtPUy/z6UhBygjXxrW+1nlSLRVmWpDbv0
 luyWApvG1jxwbX5FRkTMUQZh3nV57RUS/UZMfzKeELPQxvTmflI97etUvqH3FMUVksosYIM89EI
 FmJyw+WNs1oo0Vhg9+DOwaJjlU/xRufdF1KQ3FQAVSS+j7dXK7DaECW0e9ttlhMg+/6+2ouNiau
 iNxE/d1F4ch0V8/Ytqjd85+l7TgiMdvCjv2S8/8I+ZpW6glyyq0OFNALFzc024UlCcDWXpnWWm2
 44GOtNrSAWGoT2FM/LQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX3dtQN3biuTur
 Cxd5Dp5+qowYHgxbMJjrEalkAjpbwreWjhIHh2rcqvlyHFHjtl4QhznB4OdWOJEwDM9sTHIAnpn
 2AhnjigFb8e/A2FX4AMUi/B0OLb9H74=
X-Proofpoint-ORIG-GUID: pgpniIIoJNzT2tTVb_cIgKTXQg-XEGdz
X-Proofpoint-GUID: pgpniIIoJNzT2tTVb_cIgKTXQg-XEGdz
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1be3c6 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=TTInJKTO6Ash-zTm19AA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047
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

On cores implementing FEAT_PAN, SCTLR.SPAN == 0 makes the CPU set
PSTATE.PAN on every exception entry. With PAN set, a privileged access
to memory that is accessible from PL0 takes a permission fault. The
translation tables U-Boot builds for AArch32 map memory as accessible
from PL0, so the first privileged memory access in an exception vector
faults, which re-enters the vector and the CPU hangs before the abort
handler runs. For example, an external abort caused by "mw" to an invalid
address hangs.

U-Boot does not set SPAN, so it keeps the value left by the previous boot
stage, which can be 0, for example when the previous stage starts the
non-secure world with SCTLR cleared.

Set bit 23 in _start, next to the other early SCTLR setup, rather than in
cpu_init_cp15(), which is not called when SKIP_LOWLEVEL_INIT is enabled.
On cores without FEAT_PAN the bit is the legacy XP bit. Linux already
sets it when enabling the MMU: 32-bit Linux in the v7_crval mmuset mask
(arch/arm/mm/proc-v7-2level.S) and arm64 Linux through SCTLR_EL1_SPAN in
INIT_SCTLR_EL1_MMU_ON. For AArch64 U-Boot, bit 23 is already set through
the SCTLR_ELx_RES1 masks in arch/arm/include/asm/system.h.

Signed-off-by: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
---
Build tested with qemu_arm_defconfig; the resulting SCTLR value was checked
in the disassembly. Not run-tested on a FEAT_PAN core.
---
 arch/arm/cpu/armv7/start.S    | 9 +++++++++
 arch/arm/include/asm/system.h | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/arch/arm/cpu/armv7/start.S b/arch/arm/cpu/armv7/start.S
index b7c883cab91..f58f8174660 100644
--- a/arch/arm/cpu/armv7/start.S
+++ b/arch/arm/cpu/armv7/start.S
@@ -98,6 +98,15 @@ switch_to_hypervisor_ret:
 	orr	r0, r0, #0xc0		@ disable FIQ and IRQ
 	msr	cpsr,r0
 
+	/*
+	 * Set SCTLR.SPAN so that PSTATE.PAN is left unchanged on exception
+	 * entry. This is outside cpu_init_cp15() as that is skipped with
+	 * SKIP_LOWLEVEL_INIT.
+	 */
+	mrc	p15, 0, r0, c1, c0, 0	@ Read CP15 SCTLR Register
+	orr	r0, r0, #CR_SPAN	@ SPAN = 1
+	mcr	p15, 0, r0, c1, c0, 0	@ Write CP15 SCTLR Register
+
 #if !CONFIG_IS_ENABLED(SYS_NO_VECTOR_TABLE)
 /*
  * Setup vector:
diff --git a/arch/arm/include/asm/system.h b/arch/arm/include/asm/system.h
index b5fe60b6971..bf1d2264540 100644
--- a/arch/arm/include/asm/system.h
+++ b/arch/arm/include/asm/system.h
@@ -2,6 +2,7 @@
 #define __ASM_ARM_SYSTEM_H
 
 #include <linux/compiler.h>
+#include <linux/const.h>
 #include <asm/barriers.h>
 
 #ifdef CONFIG_ARM64
@@ -399,6 +400,7 @@ void psci_arch_init(void);
 #define CR_FI	(1 << 21)	/* Fast interrupt (lower latency mode)	*/
 #define CR_U	(1 << 22)	/* Unaligned access operation		*/
 #define CR_XP	(1 << 23)	/* Extended page tables			*/
+#define CR_SPAN	_BITUL(23)	/* PAN unchanged on exception */
 #define CR_VE	(1 << 24)	/* Vectored interrupts			*/
 #define CR_EE	(1 << 25)	/* Exception (Big) Endian		*/
 #define CR_TRE	(1 << 28)	/* TEX remap enable			*/

---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261208-armv7-sctlr-span-ff025b6b76b0

Best regards,
--  
Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>

