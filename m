Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBD9606A33A
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u4iftX7z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSnkzL23;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8sv6XSX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90C9D81102;
	Mon,  7 Dec 2026 12:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XPXVOeMsT4EI; Mon,  7 Dec 2026 12:02:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CF640810E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644976;
	b=P8cdiIxDe63yqMF1XMwRaqa/UnBU4HriP4VrQl8rTy5sdGJnAgCYHxkWkJPmNAEDh8H6
	 JVUr45RjcW9C/K5DIqn2qZB44SNZyOz9Yz1N96o5KXPdMeiuBasRbzNzP4atSp9zJeZV9
	 Q1aZJHu0CttcEenrKObh3Lj6k8D8qnWufQ9aUvWafBOgLw5mIAWUTJt4G6SVTUD0zjxeQ
	 bGNMZnMcDcqC6jDTcAfJZhFa9mnUCKWcuUar1q14lCQDp6BbVQAdGlMucH1GcmvlpqyEA
	 FfsQct2nPlELSddE8ESBlFcCBI+tBXgoIiikmYS/6yZAlJxZ7B5j99r5HZTx8LZeD4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EAbXaIYHumcIwelEbn5jbotZ2P2pZDV9ZTkk9kqq/WE=;
	b=R1ADmUGa9AcJJa132cx2ofem/g49ob0mYgCeygsp82bTM54xt/0LL4S078O6s1avCqB5
	 oI9kA9+43xkp8qjcID0Lmz3Zxw91nbs0qI4AsebC2FJZX1PK1R8P2gbokXEbfsOMVQrrO
	 MZFXROzyLlvUX+TTqCgbEMvd4S4cTGzZzhuHz5z5YFCBsJOvw7/Hznnr5OtT9l3duMofL
	 YEN4FxqGY3u56Al/QqOF/ef/8BjfPV+sPC/D4ILzqmO/4IWtIOhGCdv6gAakn/ENX+7XO
	 fqhWXs+rRprws4VOm7H1nEZG7cPO8T1n0lpTS9I2KpSeVZwqWG34zzr4V3i22MSPgmQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSnkzL23;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8sv6XSX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796644976;
	bh=EAbXaIYHumcIwelEbn5jbotZ2P2pZDV9ZTkk9kqq/WE=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u4iftX7z2VfgW94SmYTKqUevIBuay0I4iXvYrV7HnCRmxyCJSIHNtoDG8RAjtQtsA
	 cSmcaamKXjnvjTXIMdG+3XnqTk7ZafU9e1wWND6U5qLq/DarQo7bv0U+vEE3b5l0S+
	 eoTVS4tfQ/XIkX6HcPY6JQYS9CFboKZiHFmF89hzLEgZA13x6l5sz4svNqlUpod/8Y
	 Yi8WdGhrzhpUreVxiej2f7yigsYJOLXSD60FFLgNkq1AOegv/kuksA6ATdSZRoLpKl
	 pU4JbJMUCXOHUNAFxuKjihGAxocwensVuvknchQt1cz6ZHwkAWSxwQoVxgWYVx4N3m
	 6ixKSom1TbbWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF640810E2;
	Mon,  7 Dec 2026 12:02:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6364B2A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:02:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4993C810FB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8hL9kWcya3Wy for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60DD8810E2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSnkzL23; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=B8sv6XSX
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 60DD8810E2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:02:54 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQ9xx4162282
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:02:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=EAbXaIYHumc
 IwelEbn5jbotZ2P2pZDV9ZTkk9kqq/WE=; b=gSnkzL236Cb9AO2M68o9eCOloeN
 N6XWaZ3gNVJdu4t7L6f1C8U39ogtxGAjkqASl5+FmZx3punbNVGIUrt9IY5iROSg
 KvVSmgAlqbgHRkgZ8KDNYgol/XIKX6fTXp/E68g9lwbOIU71N9ZIvOtYexuNAKsN
 c92yyCNYJUkQLR7yfrAYlMI4fFpjt5OUa2cxOgJig0Jd2lUeXtMELG2DIiWwtcj0
 ytLeEyQzlKoespRnCElW71QAigKAJRObljAxByEBj2GEVqI46aBv4xjnz4BhKQyG
 fDDja9wZHMM220IHrDx7elt4EcGVrJjYXmnnUUkJNvtV6Cjqt+whVgFp9Tg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0e9u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:02:53 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-387504b29bfso9829853eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796644972; x=1797249772;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EAbXaIYHumcIwelEbn5jbotZ2P2pZDV9ZTkk9kqq/WE=;
 b=B8sv6XSX1DDK2W6bl664rpsY5TsQhZNeNfUBjN6RmJmNFDu/s6hGREbxYK9P8UMFsM
 nAgmiL1j5a49CjEjDaC/9nduBs+vlBz8WWtY3c3WVf2RZuj9wv7dp0Qdi4p25xX4vl3T
 XoTD/bJ0aCUwv29Q1EqQeLWK4XwfXrQQGXw7AAUQMTLT4tbaPgNeuQ+Igns/DkH2nEXo
 cwUB/0VKLeIjkJR3CiZLZ1tf1x81LxkvzJqnegNDIcopygNBmxWsKaI2BfAusqllnet0
 zESfh0fS7dyifa+NBO28jRf7BUlBAObikXc+3tLtZ0UnLbUAfTNHdZLXm81EVfZdH3p4
 y0WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796644972; x=1797249772;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EAbXaIYHumcIwelEbn5jbotZ2P2pZDV9ZTkk9kqq/WE=;
 b=iWFPUiioxRNHttMNWELL5RpdbtQMzi8X9Yb6z/oJHrjGQcSeAtOc5gOa1uZeGEnu+w
 DZS9So5jhD+IFoYhLPlZn/c6Qv1JMiSGqkL1E/PjeSHbE0J7WOzPMprHbxGkhgm2xVFR
 ECZDj/DR9nY6eO+R4ktB3X+fLFAHAxKarAouSsJqWQnVpLzUfl8zBK57UUyQGRG0Oz0E
 gcYbNFhJkc6zjrSyzBtW/1h/R9hbbRo+fN+EmR2/oMKj49CugYfQY0NYdoHopNVA+HOf
 EkT6OUudFe+Ks5NZPJTmZSyGILFnMEeHCstxBOF0NJWjpyi7V6RGqxtEbPuK0Pp7R5aP
 AVng==
X-Forwarded-Encrypted: i=1;
 AL+hErFK9Wzo5qbB0UYMPacojXy2nGFkWjG7qCBOlvIlso8T6EXSL3QetHlWBGepfgQ+VpDNZ524AaU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFfrWzet/gnBAiKhyJTX+zAaL2J2zYbYpXXZaEmjEW2igX6SP0M
 GkVclan3KuBqbNwsbjoGbhBZ/vIkf/TIBd38I0zzwbZMf08tWx1nfXmcyQ3uwwcchNl9tkPXMyb
 6aNXd7Hz4K3mVA6CsziTMhtrNwz6Vb+9KHN8UVSUC1LQFbnbdGe/4csA7yOby9N6mkmPC/Oo=
X-Gm-Gg: AZFdTZetvXewdR792qC81dH3NR5saWRxowbv27Ch5A6rcdqTDg78/jBg96dGMiV07nr
 UiWY3FsNpbhTX/BrY3dNBFbp+pQC/m/Fa7lRJXRl7ywX+9siLqSWNoyx7Mjm5jDl2qYl+9I0yA0
 8Koihew2nPvj9xrgIUdFIr6NX5xlRr4vf/1+XDaAHdGHzfqN2lXQcdcTbKsmqrh8iGWjmcj4Zvs
 tltT2c/tCHtwdd28rkVQT6c9d+SJ9Ums9ijeZXJ7zh7xxPo9Q2SUD5MWEdVe7Z2ZApbNCS6eFBR
 wYDdhsT/Fad+dqsPw5C50xp4BubIPAMxPLnMCyhjZA46CcPClrJlt8MP1PhpUWMtGrWA7N+tvkm
 iVLDJhYnQL1kZgu8JNrHHe980GBbXey56xC+P6qrxqJfI1y3+NMqF8lKNkwY+mvTXAhB/eMSX4e
 9fmw55MMGoQiHMbmekDl8Tufrqyex8bW0y7fbYMMfX4VPnpOKKqnqx0r1p67yffnY0i4o=
X-Received: by 2002:a05:693c:8311:b0:36a:1709:458 with SMTP id
 5a478bee46e88-387521653b8mr10213981eec.27.1796644972069; 
 Mon, 07 Dec 2026 04:02:52 -0800 (PST)
X-Received: by 2002:a05:693c:8311:b0:36a:1709:458 with SMTP id
 5a478bee46e88-387521653b8mr10213950eec.27.1796644971409; 
 Mon, 07 Dec 2026 04:02:51 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm45542416eec.25.2026.12.07.04.02.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:02:51 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 nikroks@mainlining.org, jbx6244@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v7 3/9] phy: qcom: qusb2: add Shikra PHY configuration
Date: Mon,  7 Dec 2026 17:32:20 +0530
Message-Id: <20261207120226.3658324-4-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX4/13ZeF8ZCra
 DcXPPbklzb0kekuApaIA4xIx+vUKlCsoRjjjayliuBttc0uR96hczjjrKMgv7VlWHcuG4V8XNMK
 sYo6qsJGqKULqRdvFVg6JCHnR+G50pA=
X-Proofpoint-GUID: XEdu9f2PCQSEQrij6tyZ28ZAHGC2QOBy
X-Proofpoint-ORIG-GUID: XEdu9f2PCQSEQrij6tyZ28ZAHGC2QOBy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX/nRemzxrfPFV
 sqg5aadRVtEjXig7ycIM9CKjHDp+9hHSYJsgoHl4jr3vkYd8q/9JLGPiMFfXL/pMdRc82Lgkkq8
 HzAUtE9auL/wX7HBQpkIdtzhKS+vYa7XXtWZbd2xyYdHu90UxGUzZqifVemHNWRGmgofipRupbv
 Ad3hT9JEo/mKR/3X0J+kCeNrmS6ExkLXcUclD5DI3q5ujXkrMcqHk69LJaN2lgOmQnxwdhM4+nx
 BWw1ZA4ScHVyBJ93chcSek+uZoBQ0gmBPV7oB2D6SzMtyog+zQBXMGHJRblYaF/Q8RSpgIZ3wB5
 ejpb44ZjPhC0kPwkEw0pvzgB/jgeOetU4uvnwKl3F9Sqxkmn1ZNnyO5wRS3WGHf/VZa/UbXfLAt
 l5UD8wrONq+iaawR3JhD2nNbgEDlzCqw9rTd9Chru/QkLrE5JdNscAQiDJ471rfAEu4bFTrBMy9
 nz05xknvAn+A9WApHLA==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16a06d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=qtZHeC2-AEtKh8AW8voA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the "qcom,shikra-qusb2-phy" compatible by introducing
the required PHY configuration data and binding it to the QUSB2 PHY
driver.

This allows USB2 PHY initialization on Qualcomm Shikra platforms.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/phy/qcom/phy-qcom-qusb2.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/phy/qcom/phy-qcom-qusb2.c b/drivers/phy/qcom/phy-qcom-qusb2.c
index 6278171b100..f5214bffc52 100644
--- a/drivers/phy/qcom/phy-qcom-qusb2.c
+++ b/drivers/phy/qcom/phy-qcom-qusb2.c
@@ -310,6 +310,18 @@ static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {
 	.update_tune1_with_efuse = true,
 };
 
+static const struct qusb2_phy_cfg shikra_phy_cfg = {
+	.tbl = qcs615_init_tbl,
+	.tbl_num = ARRAY_SIZE(qcs615_init_tbl),
+	.regs = ipq6018_regs_layout,
+
+	.has_pll_test = true,
+	.se_clk_scheme_default = true,
+	.disable_ctrl = (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
+	.mask_core_ready = PLL_LOCKED,
+	.autoresume_en = BIT(3),
+};
+
 /**
  * struct qusb2_phy - structure holding qusb2 phy attributes
  *
@@ -505,6 +517,8 @@ static const struct udevice_id qusb2phy_ids[] = {
 	  .data = (ulong)&sm6115_phy_cfg },
 	{ .compatible = "qcom,qcs615-qusb2-phy",
 	  .data = (ulong)&qcs615_phy_cfg },
+	{ .compatible = "qcom,shikra-qusb2-phy",
+	  .data = (ulong)&shikra_phy_cfg },
 	{ .compatible = "qcom,sdm660-qusb2-phy",
 	  .data = (ulong)&sdm660_phy_cfg },
 	{ .compatible = "qcom,sm6115-qusb2-phy",
-- 
2.34.1

