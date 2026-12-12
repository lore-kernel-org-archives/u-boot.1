Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9768606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 02:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Upq0TU9B;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/rCEDj8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gv5TxKYC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 060BD60821;
	Sat, 12 Dec 2026 02:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yJ1i6QqkrB0e; Sat, 12 Dec 2026 02:58:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 67033606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797044334;
	b=MIa3+lTsp662Re+i0r3Di9UAaxg+LXhYDzHdbXeJUQGUqaAeBqGykdMuG/Fkc8YHtr8w
	 JlNvEhDqxije+g2pOITNEOlAsxxL3FxGCzp+Pj9F+kVexBxzcbwbdJ8cSoSgVP1w7apUt
	 qgsVkJ5W5h0PJomxZbPnEeLJBJtDndvTJKzJpzNJ6FkWDXwDv8Wl8LQUoVVnM9WHKoP97
	 CJcWrIgx14INAoJdx1/Xm4IaZmM9Veu/Yw7bk/Pzz4NLwja3CuY9/4H/qrv3JCf/yfDGw
	 Q6NyKcdu//Htc4LZXiaoduHTv9AsBB27hDwk0DCKWfbxsdXuTM2GEq4hLfE5KZG1hrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797044334;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Gebn6SDUr1Hmn2x8QhvT8rKtg71/NfMzA0Qvbv2Ls5E=;
	b=M6ECzNebICpHQ7fuz8Qvm+XpgMOvG8TwP8YTscUmA8RFVM5kiS99tJ+4FjBAoYBCBVgx
	 v6AdC5pe2Euwsq6VbFtiUhW2F5XUB4AoiP9BqfOiL5LYNDSPDCUUShJqp+AII7TGDqCbA
	 sN5XL/DZdRvP30/VeRa+aqdpU85OSi2FBpWopQpSRbT5dv4X8K1VK1I5SIQ8t/MPdawgL
	 hN1imHEKc0Skagd0ofsYugl49eELxT0jVGtO4uYgl/8beSGoIvZxODtJ8dC81IzteC6AJ
	 PqBhKaxGuaGUcRkOgwcGplz4z35odwN1K5wpRODoXeow1HbqorSk+8JZsVHSuhlaUnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797044334;
	bh=Gebn6SDUr1Hmn2x8QhvT8rKtg71/NfMzA0Qvbv2Ls5E=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Upq0TU9BodQIiOfnlPFUGTHxAOHYNulmF1MgroRZb8ilBTx4PO24rlFDI3EaQv1Gp
	 JeEcMwdWCHOIzz99EYXca0CRJek7ZhE/8iXJZSL86rCrx7XZCaiDyE+xDw1TilIr6l
	 vJCsaNbWxrAVvT65HFg2yz3HJfFimfXhByoy7dH6MMlLKF5G7aPFbVqfLptfym5gn4
	 QZ5JXdA04Ju4uT3CNLp7LdxPytcJLRq2cs6SxtmhzycAnJd6MXPvr4aNlNnH3NyIEK
	 xLq3ho/xEP09AG23omvJstlgkGqFkHhRDTFtcl4ao0pwj7A4H4Bxg2Cj/qDR8FfIQq
	 jf6ZhgZT0D3UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 67033606A2;
	Sat, 12 Dec 2026 02:58:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 87E7836A
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8560340C03
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZnE1yl4EiY-N for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 02:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D830540BC1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/rCEDj8; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gv5TxKYC
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D830540BC1
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:49 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC1SKgL2461829
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=Gebn6SDUr1Hmn2x8QhvT8rKtg71/NfMzA0Q
 vbv2Ls5E=; b=K/rCEDj8kxu0O7YXl+sdoT547LYgPpqlCEKu97ssBJwfVLZpSIo
 rh16FEtGztfzYqf/FKy7h4L9a+L8dWzHZydkqjah6q+VHLgu3Bq6HpAKpL6vOjo6
 oLbvXjLI4vbWq1iwNUDJ2kNthnpnHNXWKA3MuhXAvS7gI0K05ACXzfEPeiieORrZ
 fk9w6CiBr1EopaPgTjIs7faSOujkESNMMnACHWJcBvg9xAognUY88YiEh3keado/
 PiyshrF8qkosVYmvG0eBLl7wDf06LhIGTfdSn2pIi/mlPd4tbFMn5TpctSD2Hr8/
 FBfiB2hAQwf2uxer06BEwvEkSIIYChQu3kw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jguyf09ht-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38355b03cb8so1667603eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 18:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797044328; x=1797649128;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gebn6SDUr1Hmn2x8QhvT8rKtg71/NfMzA0Qvbv2Ls5E=;
 b=gv5TxKYC9s+MjsarUrBQP2WjUFfEmhxgfW+zzASAEhCO4QNXhyoCSlGjO+oQndECaA
 jTJBQe7dU/2qkyrGA09Eete30p0CFHkbHYzFzOfNB/kvH5lPi5a2Tx2k4qyHNUEPbZn3
 3oGsPeDs12fKcX/ZeGH8VQoXxYCKcF1pPqKV56C40cSCmIVOSjSBf10M/2Vt/3o3vD4j
 aix3dztlXB/EMPdeB3JdFqmjL8NkYvfS7Jm5Px6722lBJhmZXKOH3YDn54yFO5kefjtm
 11vQWGUZGryyEo6lRCqD3erkTM+aMng2OSOpKozTJeQd0JxfZIsJDFJK761fbfgRtJyc
 3uIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797044328; x=1797649128;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gebn6SDUr1Hmn2x8QhvT8rKtg71/NfMzA0Qvbv2Ls5E=;
 b=FxEI9n5PCfVKFMw1DLf7rHZTFtcZJut2JJILLT7Arw2RTpG6tNONsAIt+Q0j8FzPrS
 VwgDN6Y6IwmGIEFyUiuWEyQPvjRvsnVinAXPILJ0CoNLi1Q/nYWycmKsKkkdMUbU+YVZ
 A9jJrCmgF+U4ua3KioQzSvPomAez+IOalH1eQytFoe9ypcLpUVwZXm48EKVkg/un10WY
 O2iFigJgiIAdUr0T1ao+lSYSKaGxav3rG2aIuozG6dHIRd9E1FG0+GAn8Gzyji/vMhkx
 Y75aqep1s1Z549Ue8mVzOCrTCO8MKlPeIyRX+Fl+l3fnN1mqTCXEsmN8rxbF/+lWpo7B
 uagw==
X-Gm-Message-State: APuU4Z/pk6elp7/jYaf0TJguKhDyPWw5lK72TkUEo+QGOobPf0jIZXny
 CUdkXMGxCj6yaLmpdWa+w1aqhRewjUSb5h8mze3FQoY99bRj1Pb1tKVELM+vwCCeR3eoZxcXPaX
 4Gj4SGGPgge+2YEnF7ns4JfNBCwisUxJ1YbGYPdmmOlXIBQSctTRFaNNZEF83k8ffhCIbxPDtS5
 MbxDM=
X-Gm-Gg: AZFdTZexvoTaz4p3Yk0A7ndeZgXyQkDuuceGZju/r1D52p0rzhPXfahHbVRHzyhNyqv
 7NstFeyoViA9JpOEVtD5lIjKpx1vUJwgFZ8oeZtwErs2c2iC6jlD2PNQSEfJYHEc+2KWnq5Jdky
 4VDC0/Sz8OmojwTaaDoX1mfBUTpGdH3qPxoyV28I10qAQwb2N1dGOahZF/CyhRMHwxnfXTNPnOO
 eAkAHHywYroNiSXZGCpevX+EJEp38JCZlP+P5kzkypIkOhf1Uo8zibuhh+hKdsbaI7l4JHb/McJ
 tNIQngNQTV8p/WTEIav7aI2pmK9R/efw1GcMKSCked9XdK46vBdEQ/F8r8ZQsWKJGBQTcdhyz7j
 PYMQMvILQjyCnQFhWb7sSyNqfO370nTDg8jdwo+sQamD1prh7/HLSs3nwtgFaGJlwTMVHbepHfB
 bCfxnB1DY8uxwelJhk/hqtwzKm7VTE+Q==
X-Received: by 2002:a05:7300:8cac:b0:387:702a:f166 with SMTP id
 5a478bee46e88-389e3615995mr4379197eec.18.1797044328065; 
 Fri, 11 Dec 2026 18:58:48 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:387:702a:f166 with SMTP id
 5a478bee46e88-389e3615995mr4379169eec.18.1797044327505; 
 Fri, 11 Dec 2026 18:58:47 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770a967sm2104213eec.26.2026.12.11.18.58.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 18:58:47 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Digant Shah <digant.shah@oss.qualcomm.com>
Subject: [RFC PATCH 0/3] spl: Add support for loading ELF images
Date: Fri, 11 Dec 2026 18:58:42 -0800
Message-Id: <20261212025845.817597-1-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX2pAKcgWlhNJW
 llEAr8AqrUjlnqhYL4i+bvffbH5f+GN14wJA6EgL0EjZmPFIjeTIZH39o4Kza5PPWnvq8SVe5kv
 sZXhaMpZZlgws2jdKRnoBEBJnf6/2jk=
X-Authority-Analysis: v=2.4 cv=VLJIDNPX c=1 sm=1 tr=0 ts=6b1cb868 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6NGGs4La7OiK2YL5-KMA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: Wxw5m7NDPa6jcmXdZj_18VTqed8k7Qpi
X-Proofpoint-ORIG-GUID: Wxw5m7NDPa6jcmXdZj_18VTqed8k7Qpi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX439p37XQo+xH
 lvI/YphBJUfdkB3JUi0JSzLYXwXB0EulC6iQH0rLxY4hENP7fr4q6MigcSRRmCPSezvcKKHj7uH
 ZWp7CZWj9M0PputoG7/HJonVpbEpIofZojGNYZqS+DmiFIxOyfByxQlnvXUum+rJv2Lkhz6sawG
 GTUziMeBIh5fI43uXygBskaINhxHRsoJytWNiwVE+5meHmfVS6hoKiW6HSdK5JGvBQoAxRU3M02
 wrw25GWr2VpTmKAJc5DUp55tbSvafMpf/p1FdsJ0rvjRwpq1UxOb31mmtB9aNQ8V+VcLAAOdyT6
 7+hI6GCPoJKg3oblODd8V2V/IxaIpfiVp8UtpF2RPZYLIXtkgmGK39elDc59KjuHPTD+ixxhwup
 7JiMHGrfJiUGLoLAdosOp1I9YpEQfrWZD9xGCOFPt3OgocIN4jdQWNrJlBW/jvTD0JQ8tw5sACE
 YKJzHGtnETpuF+w/lKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120011
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPL doesn't support loading an ELF image from storage. bootelf can run
one, but only once it is already in memory, and a board whose next stage
is built as an ELF would otherwise have to convert it to a flat binary
or FIT.

This follows [1], where it was suggested that the existing load methods
already fetch the content from the device, so only the ELF handling
needs to be added. Patch 1 adds that, behind CONFIG_SPL_LOAD_ELF. It
reads the PT_LOAD segments of an ELF32/ELF64 ET_EXEC image from the
device straight to their physical addresses, so the whole file does not
need to be in memory. The rest of each segment up to p_memsz is zeroed,
the cache is flushed and the entry point is returned. Block devices use
a bounce buffer for unaligned head and tail data.

Patch 2 calls the loader from _spl_load(), so it works with every load
method which uses that function. Patch 3 adds tests.

The program headers are read in full before any segment is loaded, so
the offset, address and size of each segment are known up front. That
would allow several segments to be read in one request if the block
scatter-gather series [2] is accepted. This series does not depend on
it or use it: segments are read one at a time.

Image verification is not part of this series. It can be done on the
loaded image once spl_load_elf() returns. A board which wants to verify
in stages can call the helpers in spl_elf.h and check each segment as it
is loaded.

There is no in-tree user yet, so this is an RFC. I would like feedback
on the approach before adding one.

Testing:

- The ELF image type is added to the existing SPL load tests.
- sandbox_spl: image and NOR tests pass.
- sandbox_noinst: image, NOR, NAND, net and SPI tests pass.

Based on u-boot/next (1ee9117fd70).

[1] https://lore.kernel.org/u-boot/20260827214054.GG3959812@bill-the-cat/
[2] https://lore.kernel.org/u-boot/cover.1794628845.git.urvashi.sharma@oss.qualcomm.com/

Urvashi Sharma (3):
  spl: Add support for loading ELF images
  spl: Try the ELF loader in _spl_load()
  test: spl: Add tests for loading ELF images

 MAINTAINERS                      |   6 +
 common/spl/Kconfig               |   8 +
 common/spl/Makefile              |   1 +
 common/spl/spl_elf.c             | 288 +++++++++++++++++++++++++++++++
 configs/sandbox_noinst_defconfig |   1 +
 configs/sandbox_spl_defconfig    |   1 +
 include/spl.h                    |  14 ++
 include/spl_elf.h                | 110 ++++++++++++
 include/spl_load.h               |   4 +
 include/test/spl.h               |   4 +
 test/image/spl_load.c            |  56 +++++-
 test/image/spl_load_fs.c         |   2 +
 test/image/spl_load_nand.c       |   1 +
 test/image/spl_load_net.c        |   1 +
 test/image/spl_load_nor.c        |   1 +
 test/image/spl_load_spi.c        |   1 +
 16 files changed, 497 insertions(+), 2 deletions(-)
 create mode 100644 common/spl/spl_elf.c
 create mode 100644 include/spl_elf.h

-- 
2.34.1

