Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C726606A325
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NClfa2cT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rk6wp7ua;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mx/Np/K7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19E0D4057D;
	Wed,  2 Dec 2026 13:30:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HbTJIMtmZsMU; Wed,  2 Dec 2026 13:30:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4742340927
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218225;
	b=M3RusKv0VdCIZwxtPzKd4rFgNeBGyTuqXKaHH3JvcnaS3O3kpnx6VqMuOvtEG7+T6Vp7
	 XAKa+fwAZtXcruibliMoTHA6RHj7Il424DiGvrgN/K1xSalsDIttJAyM1w+qUt0xWOc9e
	 4EUQJ9IBroAkXelvRR2mGJsMq5+N7bPdTBnj0iup1ZZLlnvULGeIeuv9L5lVbvWm/jFZC
	 axj4mUIJ1CMTrg6mjBmO/YeNRuU8eVblzEHZhl1ZP93NxXWO/9M3rTWroy05wWOreg7i7
	 fbnok866wqPX5jtw+zSO9NiHYI0Bhb2GZs2zRSIU5r9HxbU+L3+NMHJNduhX7jOhYkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dzMgU3fvIL/ftLEJfNFEzPUxHoDm+Cxvydpyfi8+Qi4=;
	b=TzEUaE439bEC5RxaWjUZtJkUm9UkM/+XxqHKQ5MxAw6j1LR6vZgEaLVeMM+42ka12Aud
	 HW7a7CgQ+DxATSd1V3Pj5LDX/PXWA2j+Yto8bcxB/qpp+MyF09qUutjpttHMv/KzuowLb
	 aBIeGo6QlICJyAX532NBBK0XYdECiSOvK1Blsuy1RD7H6nJ4c31jPNyuu1ttXrVblUD1y
	 FakcZ/VhtwUuTiwY6qVNUWTfBkj/qp9/A0GDVYpxwa7hxJswTHM4IqVaThHn6tgZZAxpU
	 jDg51Mbl18XTmYEmGrBftM8QVRYzPH/LfsZyeADRRVw5hluvHaiZrEXbYB+vkdxSpvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218225;
	bh=dzMgU3fvIL/ftLEJfNFEzPUxHoDm+Cxvydpyfi8+Qi4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NClfa2cT7t6WQN1yvuDGOR8EYp2ZyfEwQcDI3joP9mIKtYC3QYj08ZkMrUhww8mEM
	 cUXwN2p76z6kA9UlATOLNqTurN/PsL4OSMJMLrv72kLQHPXav8ssIjoWW9stl5zPk0
	 om68ncc18skKNwgEzviqxjz2ZrqHlcvD+I1wvaWt5GXYryWThgF2sMeDfb/YI0Teo4
	 9fxqaOwaGbcS9Naa21WoJfE8MjnDG4eDqtOr4g9plNni2O+mzBeU2gJLHl6/owNXCf
	 D9i9NvQT0WgI8s20Fil02Rg6e09fQvcMbuLWRHXb+vLIZXNYlVBJ4zciJZTMHyqg+Y
	 2uedK5XrpeE3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4742340927;
	Wed,  2 Dec 2026 13:30:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C0972427
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A625D40179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wMA3-Dm-4e70 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 05:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 00EA340082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rk6wp7ua; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Mx/Np/K7
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 00EA340082
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:24 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22uC6U3933127
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 05:31:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dzMgU3fvIL/ftLEJfNFEzPUxHoDm+Cxvydpyfi8+Qi4=; b=Rk6wp7uaNTgFf1hC
 QbhesSDetBHmOs5LkOdrlKte3tKxK5lKCkiHWlAeD/B8uABateonB+Q/gCR7ezZZ
 7DHzuf+YGYHkUKLPzCX+pfRkLg9QgiRcJMezkYFoMhdg5A0VAoL/BRouGLXqMP0Q
 4lola4cI+N9lsc50cbry82zrXIR+wkfG6hWkgRTxf5FcfkyUNthCjfeHutS9YAuS
 Hwl1gHws646IYOh6l+WVf4IQM5/MrQgwUFE4FERlpcrP9tsJC2yFcmHmZ1l4/JFa
 jFG3Nfr5rjK4Xtce3jKlnElozQaMCU3aBjLTq2lsFxTiqXnnIoTu1CwEmNejYyor
 jgGo7g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax292y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:31:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38711d03e80so422231eec.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 21:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796189483; x=1796794283;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dzMgU3fvIL/ftLEJfNFEzPUxHoDm+Cxvydpyfi8+Qi4=;
 b=Mx/Np/K7uJADIurh/Ez0nkxxesQe7HdME7q3FSsrHzn3qXQpd3rro4uYiRiuhWRops
 MG9OzWwxblyhhJ1MtLi//WpBGxzHxZgZdLDO77VbOoEtI4uM4asA39y118m7aZh/1YYu
 PjBeFs8e3fF4jwAjy7XLi5pbh++urBijOyCsZcfVtVNFrCM7wPgespPDj/XzSO+0Rwqh
 ViAgZCtTWzSan+9nBdm0oAA2ezzCv9DgsrA7XfZYqeB8O5Wpvngn703XK/acEcXepUI9
 OZ+sN4bP6z+OBwHP6OycfODCu+urPxuCibotJr0jTGmPnPgaKTf6EnIKJwc84tPhbMMW
 ljkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796189483; x=1796794283;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dzMgU3fvIL/ftLEJfNFEzPUxHoDm+Cxvydpyfi8+Qi4=;
 b=VHN9XTjQjxJdQzRgnAQMSJTLxz6gvWwMOYlkdmmciEgpx+hwTUIwYY/L+xZDKE1x1Q
 1/4C4AbpP7pXNbJEuqke3PDdgARLNWszVRTsTBs/yX/YTa8nf0BojqNHl/YoRqYNqVYx
 p93+V01/aE0orDrgNNExMXYMobFAQp7Tnb5R5WWf/KBmD3ndEpA0hLchefB9nexoZ3o6
 nuCLrdnp44ZyuIHu31sE6fOkRmShz//RCG3JOeZczDjmhRiStLxcP2wem+QKnMh3uH00
 EquByEw53nU2kqzzvYpJGExIfbwi0cVvu+4GikhQmX15ChNRpiTX2lx+lFyuYfWX2KrP
 m4Rw==
X-Gm-Message-State: APuU4Z/61QsNJNBhG6AcAEd6hQp0bq8vFHRCW7VCL1VL5+1nWgqaPzE6
 C4WrPdbx9r7vfpSzoHtp13HMpo8bqKKu+OjygOfrFe0BsKh9phUm/MxkIVTYwHzDYBTE7xDTWYf
 r3z+89qaK7sf8buhbmuZpT1ow1bTap67jE+XrTNdw5uJjJ69D1H9YB6Ofahbo28WYihXZn8Q=
X-Gm-Gg: AZFdTZfrAIhGZot2J/qnAqPxjFcxJh3gFoDkBVhAiBxLm3kr33ikUMipL8ZG5eous1m
 sd7+KIYdnonxCU/5gJ511cni8YvXF8EH+ukqI5qOcXV2hrIYdAYoFIho7Iv7VF3xW9Q+JBG3wcm
 YFQM5SoFAo7jTF6XDjT/f+pGAARKgtABCNkV4w9h1hvcxGhQSofzI7rjNIorr9hAkb1AKKMDrFo
 hEW5IXG6cu5kXjQYwlBLpSqdy9hrg6x7eeNlW/ppAr6AT7yOWRQOyJEgprbdwLm8jUzAipz6Vme
 LAziuwCkbkxt2PxUN4ovV39/MM6FLssATw6E46YQdKcfBXQ+qlNCrIUzdQQ/nWQmTrNZzD+3hpa
 H3h945Bl5m2rqj+BxLbeOFeKOmcuavSxzEQEa+c9ifBzAhbC9USD3cFyInePJsQo1fK/bqwgly0
 uvp3+ALP6MaTo=
X-Received: by 2002:a05:7301:18a6:b0:36d:cd5d:d809 with SMTP id
 5a478bee46e88-3856e84e391mr60668311eec.1.1796189483060; 
 Tue, 01 Dec 2026 21:31:23 -0800 (PST)
X-Received: by 2002:a05:7301:18a6:b0:36d:cd5d:d809 with SMTP id
 5a478bee46e88-3856e84e391mr60668283eec.1.1796189482510; 
 Tue, 01 Dec 2026 21:31:22 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm126872261eec.26.2026.12.01.21.31.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 21:31:22 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 05:30:47 +0000
Subject: [PATCH v2 5/5] ufs: qcom: implement MCQ resource configuration for
 UFSHCI 4.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v2-5-f46da4733bcb@oss.qualcomm.com>
References: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
In-Reply-To: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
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
 Federico Amedeo Izzo <federico@izzo.pro>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX5dDRMxcnr9x7
 gIihwhZSmfbN/nXxGbGSfJKN/dcnUl4ZHqQA8D0KAK5tzjjgD52jPK0jm+7N1cXHg424uH2U90Y
 MYrvHuLK6N2An8qijcl6ioOwm4Jg3rE=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fad2b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ubpR4IuRfpw5QprlBjAA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: r24kBvTEp2OdGw7CT63LDxgmu3ERBQqw
X-Proofpoint-ORIG-GUID: r24kBvTEp2OdGw7CT63LDxgmu3ERBQqw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX7rMV15uv4++t
 dhQayUS2bqoXxSafVbHdA3gHMKQlyfwn25hmrvqtR0cvFCpuxZjg2q7LZh984QQeXQCCAhVyUI5
 tZYNyQCvv1adkcTxsSTdKNQkBF4Xcc0fyjPS4o909oxi9Ci19p/3aAg0LaGTVkkhT0V3Cmdkzg7
 XVzxuBdHSH8PUModmQTqZTRRcogKcjlSAvcyzgcodO9X1ni2llIsm7sBcPFc44bAB2XZRb90wEO
 E6ITez6h8Agy7q8fOPmNTwbWtY9h+//8Xe6TDidfoymYOi/hb/ojpAul8nYHbdmioGp8OUvxUtE
 PqsspfyMv7xx0zOw4LVsXEJBKtIZcuXmmu/WWoeN4Xeu8rXNsDcdZhtBFdUuZKTp9U2CLvMkw5S
 i7Uzu5uZ69BIB2LKxDKw1JaD5q0AtPFjmpwca/YVi+re0aAj3Kanq/aZ4Bhi32oHmY38MHlNY9o
 FGY7PniJ/ExVYESSADA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020021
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement ufs_qcom_mcq_config_resource(), wired into
ufs_qcom_hba_ops.mcq_config_resource, to locate the queue-0 config
bank and its doorbell/interrupt-status register banks on Qualcomm
UFSHCI 4.0 controllers.

The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
spec defines, rather than being hardcoded per SoC; add the QCFGPTR
field to ufshci.h for that. The Operation/Runtime bank offsets are
vendor-specific placement within the controller's "mcq" reg region,
which the qcom,sm8650-ufshc binding allows for eliza, kaanapali,
sm8650 and sm8750 (and requires for eliza). A node without an "mcq"
region returns -EOPNOTSUPP, so older Qualcomm controllers, and
UFSHCI 4.0 ones whose DT does not describe the region, keep using
SDB.

Let UFS_QCOM imply UFS_MCQ so Qualcomm builds get the MCQ path by
default.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/Kconfig    |  1 +
 drivers/ufs/ufs-qcom.c | 31 +++++++++++++++++++++++++++++++
 drivers/ufs/ufs-qcom.h | 10 ++++++++++
 drivers/ufs/ufshci.h   |  4 ++++
 4 files changed, 46 insertions(+)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index c7aa1b9984c..2c0f8f5c662 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -61,6 +61,7 @@ config UFS_PCI
 config UFS_QCOM
 	bool "Qualcomm Host Controller driver for UFS"
 	depends on UFS && ARCH_SNAPDRAGON
+	imply UFS_MCQ
 	help
 	  This selects the platform driver for the UFS host
 	  controller present on Qualcomm Snapdragon SoCs.
diff --git a/drivers/ufs/ufs-qcom.c b/drivers/ufs/ufs-qcom.c
index 6357fd82e12..584033ece4f 100644
--- a/drivers/ufs/ufs-qcom.c
+++ b/drivers/ufs/ufs-qcom.c
@@ -18,6 +18,7 @@
 #include <interconnect.h>
 #include <power/regulator.h>
 
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -649,12 +650,42 @@ static int ufs_qcom_device_reset(struct ufs_hba *hba)
 	return 0;
 }
 
+/**
+ * ufs_qcom_mcq_config_resource() - locate the MCQ register banks
+ *
+ * The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
+ * spec defines. The Operation/Runtime banks are vendor-placed inside
+ * the "mcq" reg region; without that region, MCQ is not available and
+ * the core falls back to SDB.
+ */
+static int ufs_qcom_mcq_config_resource(struct ufs_hba *hba)
+{
+	void __iomem *mcq_base;
+	u32 mcqcap;
+
+	mcq_base = dev_read_addr_name_ptr(hba->dev, "mcq");
+	if (!mcq_base) {
+		dev_dbg(hba->dev, "no \"mcq\" reg region\n");
+		return -EOPNOTSUPP;
+	}
+
+	mcqcap = ufshcd_readl(hba, REG_MCQCAP);
+	hba->mcq_cfg_base = hba->mmio_base + MCQ_QCFG_OFFSET(mcqcap);
+	hba->mcq_sqd_base = mcq_base + UFS_QCOM_MCQ_SQD_OFFSET;
+	hba->mcq_sqis_base = mcq_base + UFS_QCOM_MCQ_SQIS_OFFSET;
+	hba->mcq_cqd_base = mcq_base + UFS_QCOM_MCQ_CQD_OFFSET;
+	hba->mcq_cqis_base = mcq_base + UFS_QCOM_MCQ_CQIS_OFFSET;
+
+	return 0;
+}
+
 static struct ufs_hba_ops ufs_qcom_hba_ops = {
 	.init			= ufs_qcom_init,
 	.get_max_pwr_mode	= ufs_get_max_pwr_mode,
 	.hce_enable_notify	= ufs_qcom_hce_enable_notify,
 	.link_startup_notify	= ufs_qcom_link_startup_notify,
 	.device_reset		= ufs_qcom_device_reset,
+	.mcq_config_resource	= ufs_qcom_mcq_config_resource,
 };
 
 static int ufs_qcom_probe(struct udevice *dev)
diff --git a/drivers/ufs/ufs-qcom.h b/drivers/ufs/ufs-qcom.h
index 115565db7e9..70f39a8dc9d 100644
--- a/drivers/ufs/ufs-qcom.h
+++ b/drivers/ufs/ufs-qcom.h
@@ -107,6 +107,16 @@ enum {
 #define UNIPRO_CORE_CLK_FREQ_201_5_MHZ         202
 #define UNIPRO_CORE_CLK_FREQ_403_MHZ           403
 
+/*
+ * MCQ Operation/Runtime (doorbell + interrupt-status) bank offsets
+ * within the "mcq" reg region - vendor-specific placement, not fixed
+ * by the UFSHCI spec.
+ */
+#define UFS_QCOM_MCQ_SQD_OFFSET		0x5000
+#define UFS_QCOM_MCQ_SQIS_OFFSET	0x5040
+#define UFS_QCOM_MCQ_CQD_OFFSET		0x5080
+#define UFS_QCOM_MCQ_CQIS_OFFSET	0x50C0
+
 static inline void
 ufs_qcom_get_controller_revision(struct ufs_hba *hba,
 				 u8 *major, u16 *minor, u16 *step)
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index 6453464b043..ea3340b7886 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -75,6 +75,10 @@ enum {
 	MASK_EXT_IID_SUPPORT = 0x00000400,
 };
 
+/* MCQCAP - Queue Configuration Pointer, in units of 0x200 bytes */
+#define MCQ_QCFGPTR_MASK	GENMASK(23, 16)
+#define MCQ_QCFG_OFFSET(c)	(FIELD_GET(MCQ_QCFGPTR_MASK, (c)) * 0x200)
+
 enum {
 	REG_SQATTR		= 0x0,
 	REG_SQLBA		= 0x4,

-- 
2.53.0

