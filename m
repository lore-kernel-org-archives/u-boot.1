Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FA7606A682
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y89RXI4g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfXfwaMy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2446340F95;
	Thu, 17 Dec 2026 08:50:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-gfnXv8-VoR; Thu, 17 Dec 2026 08:50:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7FE3440F88
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497406;
	b=gM8SiLUEfCfvmqpfrak74Bq8imz4znswQjKCPeVEW3uk+NPhcrsEcHpJYIBn6x3145gS
	 L3YkJ8upjAFpzmCpT4YBOEBpA9B2cSfB4UyZrYqZCkjMg6jLPZSi9QOHeXzzBO6z/p6aF
	 FstxXKLVrRrZM6CFD8NdZxz8a5aHa91n3DHkk+rr4weyyqqlaAJTX38Gp0swsmyz0O+Wp
	 ZjPjqgVZsN7tHsT0idal31uu5eG8T2tlqnH/S7m6FefSX575OGRFYwhiM+66dahdF9myp
	 a6ZnSIlG5s9BzUzdF671LD/Tam5sz93wp8WPmEJkSRPJR9GD7iKcZn58EIfTNqE2XjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2IApZQIPjBVq+VyuIgHBaWebTGF9NAvf+ar1mCi+tas=;
	b=KR0U2xz3Ykv/k8d/l8mPr7qNmtVpj5wThkhLJyhMnWW4lhRYprzAVRck/yMKYrkf0Kh1
	 XuA7Rit+8Vv9b5ZnLrOlgHh5lc/ZYqiZtCfv7c7ACl1Ap8lSIsRpdT8zbPR2bptoS/DYH
	 f9whR3r/yGiv3HcOl7SToM0Foez2ZuBVg4IMJ7VhbGU24FIIAfzln82GMi3E5Ei/sXY/8
	 bomNOczMrI0misz62O2MipgMBFflzGKJlTmQ6huOu0rHPg5IaJ88rOcou+Z/40XxPCaXZ
	 Q0B5SzZJ1YShnTfNpbxzEnBpFbdxDatc0vqwKaOC5wMGXC3pNLTCXvNpc4nUH3Fu1ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497406;
	bh=2IApZQIPjBVq+VyuIgHBaWebTGF9NAvf+ar1mCi+tas=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y89RXI4g1ZEg+sdrFc0eTpdZzaDJedicHm0HyDnZtT43K3CRFDXkl9m1PF+Fu3GGU
	 ncvqso/cYSyY33PNaWs9DOSGVTrvFcpHL2jDVux3VabHnpA1YheIJZAa0ltyVAKf++
	 SY090jnt7lX3+VWFY5mBuOnpUGuJxYTNcSBc4qUS9Nr/q4AliErFVE+KnEbsh4j3zH
	 XU6YJzsyHa+InnCpJDDUoeXvJ4uhODqBKNogh4N2KIvNLZW+vkQMoryiAXYPb00Get
	 O0cfEx+os/xS4NJPwqQgM0XkBZH+9DZuDSAC6JFCK/ifCzuExjPcUzQbML/t6WgJgh
	 LrqpAsQVtDTPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7FE3440F88;
	Thu, 17 Dec 2026 08:50:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AB3BD25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:50:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 90D8440231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:50:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AIdxHbGfg1iO for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:50:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7DABE400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=AfXfwaMy
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7DABE400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:50:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF81A410C3;
 Thu, 17 Dec 2026 08:50:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633F81F00936;
 Thu, 17 Dec 2026 08:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497403;
 bh=2IApZQIPjBVq+VyuIgHBaWebTGF9NAvf+ar1mCi+tas=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=AfXfwaMyedA1/PZV5WpzYKbE2aLeK3/ZBnlZze6yp83vsHkmYCc+IWKT0li4sFeYZ
 kMipKGa9tVXd9IWrL0WfkNMf3b4oRoc9le7x6s2Ks8i2E5ZsHQgZHkpHHIyVEutimt
 RoHdGtL+p2+e2A9cWPFTTUY49L8b0XnMDSVm4yp9wTFPkMyS63Qe3OYl3SVqZkoNxK
 4XkAQuFddkL20+9j8QXsdT7wyIp9iEmLFokSZlJKYCIvq+tlVQjd6/YF5unlnqp8gI
 efeNNgeCMWDw2+kx0aTlNpllhkUSmfKXB3D03dQD0GhXyT5pVnkwwURffWUwGaI9Jw
 qDvR/f46Wg7IQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 9/9] qcom_defconfig: Enable SM8350 GCC and interconnect
From: Sumit Garg <sumit.garg@kernel.org>
To: Demeter Barna <me@fromdisposition.org>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>
In-Reply-To: <20261114-sm8350-support-v1-9-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-9-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734087.26825.8808635910951358475.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=250;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=txS34jO809n9p1aCz3srtRkKrHAjDNzd/g+xFn6MfWw=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzFfCFR6X7r+ssXcKKvZi6a4MFv+X7rOfMGfklSRb
 zdeC57b0lHKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATUWhh+O/GURdXf28ms3SP
 sEHmJae451zVZzOSime9eh11WL71cBAjw9ZbJaZr/cPd5/+dcW3O/+wz2n/vn/p903AHh5Pcr7U
 nH3EAAA==
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enable the GCC and interconnect drivers for SM8350 in qcom_defconfig.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
