Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033D3606A33B
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OLKmgLgM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSQk8tzW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C566F40EF4;
	Thu, 17 Dec 2026 08:49:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gIAOhipiMUiN; Thu, 17 Dec 2026 08:49:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 16D2340EC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497364;
	b=QarsxmQgoDZbuV/ADDfQvTD6ieTiLN4drTXnk+wZzucESpXs/PD+scBhDssXkdzQ2Df6
	 QmQqc2PJpzY2fdF7CQzacYVUj9JbDWPZxlE7TnlDdY8x0ZbrPIUG13rJEFfGejqs6bIas
	 eZ3JVP2cb8Ea5fpkuFFWhHRzYkq5LksgUdGZuoaC7MwlKUSay5E+JCdUlOCWroa2IN+8k
	 qlfwzIuIQm0YMFbNLsNNDk3W03kganQhGKgVe7rkxUNtSR3fATe3bJadKBLZ2rF17W5ti
	 1V+tzv7SpBP5/iMyLsdAdz2cV6UCmnbPlBoEzjfF6+nEoZkbRRR3gZ90mIpSUBEQ55Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=68C+2ypXWOj+6Hzqjfl8tqLlXNPsXcMqU6JuQns4/QU=;
	b=BcmpuoHNp4vuXDN8YlQsYUOMEAMzNcwpL93boP15L0Tg0PdOnfP/0yOD9ZN9MvMY9Hmx
	 laSBygmaPOTWNpKAuJ0MIXeDAr3dblhUTDZ9Rb2PeHA2J8DvQ5KVuamgihRefaqc7wZRo
	 GeEP70F454xu9QCgg7e6RAwc6FEeUtG0GR4zxelq302Ae3Zm287uPV8rjO464lMjTusu6
	 auaXue2wu12NCN75inCYqwItnUZkzUsL7BwdXG7xkNGxEN4659CulkvscxZC1FLj3ef8G
	 LT7PQdypG0SBMqaKm6+H5Ebs51Y99dC7DtTFyiGbkoqx1Ho2paAo3In5zdjPHHSW2uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSQk8tzW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497364;
	bh=68C+2ypXWOj+6Hzqjfl8tqLlXNPsXcMqU6JuQns4/QU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OLKmgLgM0w3ajINlogpVRWNbV5CJyypikZlpk8g2i05QV/AC4yDVuMjyKiligyZAa
	 CEXesYALB8RR0+J3tSOnBnRqf2fwJhlDOFVtoRjzlZfLu6LD3T/EeQWC4DgIrKrB6p
	 yVC6ivZN1JIzVjXKctDeIJsXOw8OlbeS1fGR59/cheW+jBiIm8Yk9/bgACH/ePaAYz
	 4kAdBdckA99CU9zZjdZ+iTYwLprDqybfbNadTd+rBz19oz1QxkojjaukqhW4FWvfGM
	 1Sdosri7Toi/pWcuYxgpH1swwHZSUT3LWRK6r3NrrQ4d1aUgFbyBGFx10gw9ewBgSe
	 T2RLhEOepylTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16D2340EC5;
	Thu, 17 Dec 2026 08:49:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CFA31A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2E96540EC5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CUs_Czgls4kH for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:49:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8573140EB4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HSQk8tzW
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8573140EB4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8FDEE40BFD;
 Thu, 17 Dec 2026 08:49:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1624A1F01566;
 Thu, 17 Dec 2026 08:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497361;
 bh=68C+2ypXWOj+6Hzqjfl8tqLlXNPsXcMqU6JuQns4/QU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=HSQk8tzWSSbxIipq2QSXD1zjnAN7LRk+GHT0xXYS6IaCiTV2EQe/wxBQGkRvFLo0Y
 2zA3pWDJbbUa/UIGpCkmsox51F4NJIVtkka2Otd6Bu6bi0rJmArP+ZdVWVsJ839/yh
 MAi+wobJGZhBxg+oMZUN99/n4GuPlsk8fuZJIVZzDdLNbUs1jER4YnBqKynD/J2xMd
 pyg1tQ8N4zJSOyZ81KXp14GC8HvCB2NrgLIKxkJDHrKuDwPh65AXwlftib2K1F4k8S
 GWurgjcpVTbrdZKqJhJd34DtLrgllQB7THH7F4ulMfvkpHA7gWoE6WQvfbFVWPFFk9
 K8PMayvqYJT5g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/9] pinctrl: qcom: Add SM8350 pinctrl driver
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
In-Reply-To: <20261114-sm8350-support-v1-2-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-2-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734085.26825.15575694248031870108.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=368;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=87vVGqIK7gGr2x/G3SeiDnV+FM+XuhkT5zgC84NXoGw=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzHGBwSHTLh99LDxyr3iH+ew2ZQEHpz5+DCfTUD4K
 pZURvYtHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCR+r2MDLPehq8uN+hZ/Pim
 yI2uji0XkzW5LRWl9WvPHWoXik6NrWT4K2MjJRRw4bqPaJxuo+mZzXecBczUapZ9kVpowMe7tGM
 pJwA=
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

> Add support for the SM8350 TLMM: 203 GPIOs, the UFS reset and SDC2
> special pins, and the debug UART function.
> 
> The data are those of Linux's pinctrl-sm8350 driver (tag v7.4-rc1).
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
