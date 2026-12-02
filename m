Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EBE606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eesB9Nw0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A5StxYF7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qw3fK6VZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70ABC40927;
	Wed,  2 Dec 2026 13:30:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jiO6PCHvVI2V; Wed,  2 Dec 2026 13:30:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A4C56409A0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218232;
	b=PvgM/l2O4YFTenptlNV6ojnDyIaLEh9w+ZsqbsmBRYgqIvAHsPeBVRcrAG2oPWDaC9oq
	 WZPf6bdK0eQ4GKCupmXCq51DtUda95XJXyomtTLrDq/Sdi2NKEDYEOvvg9UO2wnUCbd7F
	 6FPvewuPUvk3YaCiNFBCfNlu+tZQcyxB2tQ1ocCPHpgIZMj4mErPOzRdOeN22iR/mibWY
	 ktvAHowoQq72X8SE9NlEnPxoe7j3i4mJTfY8L2A7N7YvgNdWPWCfvY3/vpV+pvxMxaX9I
	 tKyievGuH/iq4UUs85jXrWHbCXbRQD97hPyVaz0chxyUbv7A9vmR8CtvJ6xbhgH2omQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nyKG/S9m5AqgNN/1VFOrSJ6PBLr7Dmi6zCNteJKuLEQ=;
	b=Rq+17Px81CDAEPCEgJOcgXAvkkCEpuc7XqUouj1d6HSn0mYpeGpcLUQoF4nElwyeGmCk
	 OjnJcgndxAH4Bj20leoNQ5CIISyqo2wN15S0/HL7arRwumpvFyatoVnOW+SPuF3jUO/W4
	 eSwGOMc7PFEaGOxBglMgvrRISa95gLZvpAoWIAsoYBX4yED81nmdEfEvP/fXkLm+FzK8X
	 VkQr4BQsGdPSRduLdQ/sDFpf5slss2dhSL4hoHDnU2sJ0SEbGPdDgapVUgxKoouCdI4md
	 RPWYhjj3jKMUBneSuK1TN/iJI4T4CO2FZRjEF3YxrJW6ADZxLQ2tyYRoLzPWxfkvebQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218232;
	bh=nyKG/S9m5AqgNN/1VFOrSJ6PBLr7Dmi6zCNteJKuLEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eesB9Nw0Yz9J9HoPpkX1X61cuQqlxtHiKQp3KZN6pvgIyiptorifBVFIPYmSd7jBq
	 5QStaJK6hU96oBezPTKS+QswzWNwgpnTt7NO/0ZyfbfIn1e34D9D2QqjQTYD6lpoA7
	 myQ7nVqis5+tK2vU93DFXqroaU4WV8F0pcGNyMSU5I3/owSY5sBC5eBbN/Tdl7kUIe
	 sxuHz1c4VC1HdGjWDRCwdUqqmwWja8KR0KYkEZLlU1oBGthr0ddHLSQTfezUX9IyMT
	 LGeap6NaLP9W2diXcEhuS5K3yNQJtc8Bgf919Uyn3wbkuIThs6FlbisyFPBQpjc/P/
	 6Ifh7IaDnumaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A4C56409A0;
	Wed,  2 Dec 2026 13:30:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1361D158
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 05787808D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E0xbP68UZbde for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:28:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3035F8082F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=A5StxYF7; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Qw3fK6VZ
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3035F8082F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:21 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2B52G52143286
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 13:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nyKG/S9m5AqgNN/1VFOrSJ6PBLr7Dmi6zCNteJKuLEQ=; b=A5StxYF7tLqXroe5
 OSLw3huXFH0mUYDe7Yl7KgEPfAHYIkJ/1/0jrD5TSJnjk+TkWOv9dOu7FnXQYokv
 c88qB4reuA3VemhOHmUOlj0QfKO8VZIPiAXs03+5KFUZOtkopb+KJfxW2MW+/5lN
 0tuDOs57oNpBAxdjzuRuEPMeHZaxIn46M4SvrM1YmDavrTnu1iHKBy6mXwjKvkB2
 9FeFkyQpnqb6igab0HLO6XyNoEpZDCOGuRPdqKA2KU4gAf4U6B4jG2uK3H4UPDhR
 w4YQ1wCZESODkyHirSJD7PHjpoY+AaQH6BNfJUf3PqPjSg+j9rY2lCFEUTmsFaOe
 BaWAXw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56gg5n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:28:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-384c1cdccaaso940643eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796218100; x=1796822900;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nyKG/S9m5AqgNN/1VFOrSJ6PBLr7Dmi6zCNteJKuLEQ=;
 b=Qw3fK6VZlMXs5J2abweYIYmvhRUMvC1WJnCOfKlp251TolGGExDXa9S+MOKi0X2Etu
 0m+ECdNu+q43PdDzKaE/5JXXWQLmwi1v8LvJfH8LXgMqgHJotgzK7VMj62rniifP0AL5
 B7QjGf1NEmVrMRUE5Jspr86bqwMtrF9UIZV6zZ3oh43J12eS/wBINVAHR5DxBkLXFgqF
 7v7KCdyn6IQlcLo7w+pQgrYWj2Q0U4v/p8Pn/8m+59HpTEalEqvwOUTcTTLc+CmLN40T
 81OWBcrIwZEWElDAlLORTCwZs+wi+Tg0ufr5wzgXfLOjIrP6o9uMX2CjSW49J3c6pljM
 QI7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218100; x=1796822900;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nyKG/S9m5AqgNN/1VFOrSJ6PBLr7Dmi6zCNteJKuLEQ=;
 b=UP6HkvwSOQz+YMF5QQBsdXOQbTvuSqnrvYCPBsxLG2TIf5v0x8MVuOtCJU3TEkLN0q
 mDLwx1L3OcZAMTUD1AZc+NP41PRtRvwp2tcPi72Kqwa5lDMVqBbGKfg3EnAnNEJJMM68
 aufQ4W79CexAoE6wjl5LBD6dyVcTnkns1ZAvkh/OzjQuI+6lE7wrYd0mG7yR6TyN24L0
 YhpOcO/E8G3Ec2/uZILuUE2vS+mhK/q1uBmVJ1nGjldoOMptT4bMbOIRx0bXt2oyEcEQ
 CW77kIR7qXyi1F3lb/IyJhyl2Yq369HfcqEtxQvPUhGxs4m+BitVPrl3GLlLDh7CWekw
 GXLA==
X-Gm-Message-State: APuU4Z8QTAzC8XbpjvkgfevAZvk3sTd8kR2wh4zV51MsokC90vwnt8OL
 oJ7wmEPWHX1cnoe0oJuhP/dsIvLb24VD2x2EtWNn04tPcDdSR7hPjFqvYgP0I6C8eCb2SX/i6fm
 1Jjm5VrosHQFnpwoWA2Ah3U30IOqbbIh/5raNkivUUFo/khJY6D792DHF92gsYCoIaYsw8W6K5K
 xKXf0=
X-Gm-Gg: AZFdTZeXXfvKFumMScJ1qjCw+oMjZ4QaXrNSJvLsFUB2CVpf/j2Bcgl+HsDCu+TTDFd
 BFbr1XIFRGeTFOxQGSwjtA57pn9+Zl5rPS9JtNtWcdIuH5/yVKpe/76bZsDm2fNNE+Sqo8WJVG9
 /rxJBoxLlG6xE5P3B73RBSqrqhptWm+Y6nj4QOke6YH7YVZHuJGAMCOyEK5N9qGCgubPQgMYA2F
 NWHg9MJdropra5+PGxUqpI/EpSfUm6wEOS7+0xWb8rcH8kSTAx9/k021mkEShlw8N9BbR322E7u
 6U7ySG00466TZqvAcTlaRg/ESC32bXzTNdp8W/FV3QAEYJCuPY7hX7k2W5lviJfGReWHXblSCh8
 9WUFo1R+FMdFWrxlO/rX/qv5cQKXgtIinp9xknIU/G2xpWbbQ9DnTjUvRsKAr7CcksZtbj/N5oE
 +o1+W9ksKcUz8=
X-Received: by 2002:a05:701b:4558:10b0:183:d275:cf76 with SMTP id
 a92af1059eb24-1b5568bfe8cmr58550114c88.2.1796218099477; 
 Wed, 02 Dec 2026 05:28:19 -0800 (PST)
X-Received: by 2002:a05:701b:4558:10b0:183:d275:cf76 with SMTP id
 a92af1059eb24-1b5568bfe8cmr58550054c88.2.1796218098484; 
 Wed, 02 Dec 2026 05:28:18 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b562a82b3fsm116347684c88.5.2026.12.02.05.28.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:28:18 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:27:45 +0000
Subject: [PATCH v3 2/5] ufs: core: add MCQ state to struct ufs_hba and
 vendor hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v3-2-b24e163aa980@oss.qualcomm.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
In-Reply-To: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz_Majewski?= <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX9hAoRI25Diw0
 Kr9FLolBGh+F/q4zk2fewL27ipT2moaWPMIu2oobXbub5MYDfpZ05rYsnglkbaTOKvAnCcfL8jh
 bR7NEoqX2ou/sPvZJK0zCPVV0jriAI7WLUmslIffoyRwyc373g6M+FlI6gMa/qH+xKpvHR2lxqp
 NvIMhyRK6XhNCKPihp3y7t9wSmMk90ER/ddTzl1BZRwB9i0+RQ20UuKkKxiUPtbwr3hoAe+RgJc
 b2ZzMDKUX8LSdM/QaW+n2GZrkk5/IDIBp2t7wcFGupjaHM/b85p6Z80aU9GtumgLCaqJegAYfT1
 ltfYXsP2kv5XgbJyLQUlmZP/dihIJZu6afvH5VkHA+jtx0EheWszV6dSN/rkTP3vCW4Te8T99lS
 5X3v4ik77j9C7TD28fOlc1Ljpow5HcZ8yZDMdii+s9EArv4AmVLMt6AUUSVafm0N99xng4FUfoS
 agj704Jz3mpVhnJ2pCA==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b101cf4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zQHksGAAksIZUFrcOMwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: PkVqaN6X2myl6-IE7cIdHBOD5DiYqJwk
X-Proofpoint-ORIG-GUID: PkVqaN6X2myl6-IE7cIdHBOD5DiYqJwk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX/dTqy9fS2Kk9
 iZjQkY6Hj+VL/O09nZSj1tmBK/KGMtBc9XeA+MkWEwUhd8S1D2kUVBTAJxRBTyAmjxzcPtr6Mj0
 LDHgAnSR3JjFylIorx2x1SlTq6B9REc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020053
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:13 +0000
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

Add the mcq_enabled flag, the per-queue config/doorbell/interrupt-
status register bank pointers, the SQ/CQ ring pointers, the
head/tail slot tracking and the mcq_failed flag needed to run
UFSHCI 4.0 MCQ, together with the struct cq_entry Completion Queue
Entry layout that the CQ ring pointer refers to. Also add a new
hba_ops.mcq_config_resource vendor hook (and its
ufshcd_vops_mcq_config_resource() wrapper) that a controller driver
implements to locate those register banks, since their placement is
left implementation-defined by the UFSHCI spec.

The hook is called at probe time. A controller that advertises
MASK_MCQ_SUPPORT but has no vendor glue for this hook, or whose hook
fails, never gets hba->mcq_enabled set and falls back to the
existing SDB path.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs.h    | 37 +++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshci.h | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 9f55735602b..8f95b88ccdf 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -531,6 +531,15 @@ struct ufs_hba_ops {
 				   enum ufs_notify_change_status);
 	int (*phy_initialization)(struct ufs_hba *hba);
 	int (*device_reset)(struct ufs_hba *hba);
+	/*
+	 * Locate the MCQ Operation/Runtime register banks, which the
+	 * UFSHCI spec leaves implementation-defined. Called at probe
+	 * time, before memory allocation. Required for hba->mcq_enabled
+	 * to ever be set: a controller that advertises MASK_MCQ_SUPPORT
+	 * but has no vendor glue implementing this, or whose hook returns
+	 * an error, falls back to SDB.
+	 */
+	int (*mcq_config_resource)(struct ufs_hba *hba);
 };
 
 enum ufshcd_quirks {
@@ -722,6 +731,26 @@ struct ufs_hba {
 	struct ufs_pwr_mode_info max_pwr_info;
 
 	struct ufs_dev_cmd dev_cmd;
+
+	/*
+	 * MCQ (Multi-Circular Queue) support. Only ever used for queue
+	 * index 0 - this driver has at most one command outstanding at a
+	 * time, so a single small SQ/CQ ring is all that's needed.
+	 */
+	bool mcq_enabled;
+	void __iomem *mcq_cfg_base;	/* queue-0 SQ/CQ config bank */
+	void __iomem *mcq_sqd_base;	/* SQ doorbell/runtime registers */
+	void __iomem *mcq_sqis_base;	/* SQ interrupt-status registers */
+	void __iomem *mcq_cqd_base;	/* CQ doorbell/runtime registers */
+	void __iomem *mcq_cqis_base;	/* CQ interrupt-status registers */
+	struct utp_transfer_req_desc *mcq_sqe_base;
+	struct cq_entry *mcq_cqe_base;
+	u32 mcq_depth;
+	u32 mcq_sq_tail_slot;
+	u32 mcq_cq_head_slot;
+	u8 mcq_last_ocs;
+	/* Set after a timeout or fatal error; the queue is no longer used */
+	bool mcq_failed;
 };
 
 static inline int ufshcd_ops_init(struct ufs_hba *hba)
@@ -775,6 +804,14 @@ static inline int ufshcd_vops_device_reset(struct ufs_hba *hba)
 	return 0;
 }
 
+static inline int ufshcd_vops_mcq_config_resource(struct ufs_hba *hba)
+{
+	if (hba->ops && hba->ops->mcq_config_resource)
+		return hba->ops->mcq_config_resource(hba);
+
+	return -EOPNOTSUPP;
+}
+
 /* Interrupt disable masks */
 enum {
 	/* Interrupt disable mask for UFSHCI v1.0 */
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index 90cbf87a3a4..e06911f292f 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -445,6 +445,42 @@ struct utp_upiu_header {
 	__be32 dword_2;
 };
 
+/**
+ * struct cq_entry - MCQ Completion Queue Entry
+ * @command_desc_base_addr: UCD base address DW 0-1
+ * @response_upiu_length: response UPIU length DW-2
+ * @response_upiu_offset: response UPIU offset DW-2
+ * @prd_table_length: Physical region descriptor length DW-3
+ * @prd_table_offset: Physical region descriptor offset DW-3
+ * @overall_status: Overall Command Status DW-4
+ */
+struct cq_entry {
+	/* DW 0-1 */
+	__le64 command_desc_base_addr;
+
+	/* DW 2 */
+	__le16  response_upiu_length;
+	__le16  response_upiu_offset;
+
+	/* DW 3 */
+	__le16  prd_table_length;
+	__le16  prd_table_offset;
+
+	/* DW 4 */
+	u8 overall_status;
+	u8 extended_error_code;
+	__le16 reserved_1;
+
+	/* DW 5 */
+	u8 task_tag;
+	u8 lun;
+	u8 iid_ext_iid;
+	u8 reserved_2;
+
+	/* DW 6-7 */
+	__le32 reserved_3[2];
+};
+
 /*
  * UTMRD structure.
  */

-- 
2.53.0

