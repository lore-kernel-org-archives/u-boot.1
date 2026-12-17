Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE08606A32E
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sefcwxCk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6fXLh05
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1BE7E60B8F;
	Thu, 17 Dec 2026 08:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ncr9avbWnwAm; Thu, 17 Dec 2026 08:49:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6DDA460BB2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497379;
	b=AEOl9Fl8Lm/ELZldn8v0kGxV5ePJaeCO0ZycucNH+5+8pPXPhbB8SqhLTUc136pWu8XY
	 BKCoMY84bQ+wQrGEBNITpROhC4A9S3ISjPu/UffKvz3ck8HfmFQJC0Bm1GpO3xwKutK7V
	 dTrAImEpTJgxzvTLrYyxXORJlrxDqk6uVPCDgOAW77w8HD18SltPcqKNOFWuGxcfA3hfq
	 AB6RGFmiSN6f1W3mjwG7+OTSP2SJmef7MclxcMUCZwNSZZ/SKGs9cDNkMHpqKsJ630CWa
	 cVfq4xUZ1Y81UZxryCc4smNr7VuSSQPKPdVsdcU9YraQUGTPkKASuNH8FG/KiGG4+og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497379;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2ap0uYH6oQlY3+qlBBg9T++p6eFVjRMJ0UrE5jr2rZg=;
	b=MU97hmx+MHzPxUuQrE5Ks0CfUYkJwsQ+XUp5npy0IAgGd5iAz9CPcv/1SQ/cZO8nxS8f
	 bKW0zM4ZVpLdj+qypSAivrhqt9e9/6mZfXZtMb+U5+V3RQ8j3u+AfD5ZVBN+Vgcb4z2e2
	 tJUeIeIYAJipguJKkDFBDvNO7HLn1cBrnXNQV1QGVRXh+MsWfyKT3kQQBYZnVkljhkDHm
	 bG4AKOI27jfCLY5DHmNnqLCV6C4m7cfM1UXGRaEuIOg13awM7/ufYvCmI50bkR1aOW4MO
	 R7X/6Ba3tAQ61+lNBjJPwJGlSkgb0FbjAyWdLKDUDT8SCCTVQNvZ4Lz4ngTQUqMkgjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6fXLh05;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497379;
	bh=2ap0uYH6oQlY3+qlBBg9T++p6eFVjRMJ0UrE5jr2rZg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sefcwxCkY75vwc7ZbL3EQ5O8r6WqtGWnHFsX8eEPEVcYS2uA0rvvvlxtYcO1qfqFf
	 EzcYr5TvLuGWaEgPUn4/yvTaMd5Pdmn1DPAyar8wSOW+2UHehinyEvLnUtubGAvUbj
	 HmF3RJo5asCxhgaP8duM4D48Vc0h7eRzMjF087jK7T/FLdEDGqDAjl70LCGOYe6pgf
	 +KVeMWak3WapkHtq+fgCnz9oxjBRp89EqpqCsu76t3BTpEFSyASJNCR4vPbv3wpdZu
	 zLlaN/ZFocFQjnHWG+j8v1eW0FFxi5e9Z2kd1TY1Ta+hrYQt4vnbaWB8+Qowu4zwon
	 JB1XkSmIu2ijw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6DDA460BB2;
	Thu, 17 Dec 2026 08:49:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E1DBEE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D453860BB2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cFE4B10pZWDE for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:49:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 251FE60B9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=j6fXLh05
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 251FE60B9D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1F2060E7D;
 Thu, 17 Dec 2026 08:49:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CFC1F00936;
 Thu, 17 Dec 2026 08:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497375;
 bh=2ap0uYH6oQlY3+qlBBg9T++p6eFVjRMJ0UrE5jr2rZg=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=j6fXLh05jY8Wx6FhqJRqt/MnuEqdF0t4X9AAoZaHCocaF74pBlgYgcbkZW5jmQHNo
 Hn/nuArZc91GFQBXY2lwUzEsnkTCr3v7WwWdEDK9w+/EgeJ4wR0DdBny1am6CX02rV
 Qe9Qep2JbPCpmUnpE+KwZcXHiZ4RDQloChm0xLR8wf7kDaIaTzP3SWOY44E4WrNJqD
 zFYzs033II2AqnPgocW89c7dcVR4yKbmjeagLOCqsyL2P7s5eMqMg7mAC1Xh/jW/+D
 XEVozMhBBIg8VL7XD6FiLQSNxceG8hmh/xCYgiz0poMlWjqA8Fko8FLfjrK9m5RWAZ
 zSaKESgNKTBhA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/9] gpio: qcom_spmi_gpio: add qcom,pm8350-gpio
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
In-Reply-To: <20261114-sm8350-support-v1-5-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-5-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734086.26825.11020094787704327997.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=314;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=u4i+KLvBnIiqa9Ambs9ND84lV8Dk639HdsMXxEUQEgU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzE1LJ32Zd1HE4W3TVMup7/jOsjzgdfhaMT3t0kl6
 c9bdK5ZdZSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEiv4wMszS5Q1hq2xzCXP/
 JijjGhSxOERkw6R894384fx75m/XPs7IcN1T4cZU30y30HwG887Tbb1PLGIrdpVEdM1oTGv7/PA
 kKwA=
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

> PM8350 has the same GPIO block as the other PMICs of the family.
> 
> The Razer Edge 5G wires its Volume Up key to one of its pins.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
