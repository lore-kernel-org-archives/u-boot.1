Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F35606A325
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 12:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oKWyAgC9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8IOQ92L
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B4D3608A8;
	Fri, 11 Dec 2026 12:29:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rrZSL80s0kT7; Fri, 11 Dec 2026 12:29:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77EB060A3F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992142;
	b=HWgz7hI9A3y9rpY2d9wl4qNOqS6vCsv3dgjIpfS3vJkRundGDasW3nuNKWZoPzFylpiY
	 5D4sc0Q6dky8nLd/5xoNPy14ysX0hIjVTQ5Se5Zohr2WIMgW4SBe45a+veJjgK4jpvHao
	 5HUQWr64USy4LnhLtYjcL+wQdQJfkpEmb79IdQxSUNe78RjBkT3OgV3N7zDHTUJtkZIrP
	 MZWyL3zeP0W4Zts1OPRvpbArH8nhivGNxGSf1BdHYgKfVObcN5t7IgytoUTIFW9Rqa6xB
	 jPtJuN/D1O7zRhavclRIgdQir4dL87iATh9yU6BYXXgGycGxPGkt/2ckbqwvTtfYiFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992142;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kD4JR0sAD7qCfy+pCIV8qgsbJKOBLzJVDaRcctEp1IY=;
	b=FCR4Tx/hAdMHT7Mp4ynwvOou+wu+3V3sHx4kil388lEAlBT++rePasKASIBQBYt/bSGI
	 uOwtQ4vrs7KocDt4L/e5UEKtJIeIcebipAcEstYpAMcQlXcRp31pVvt8SmogqTBIFg3n/
	 FEb6QbU68++QKBOMeroZo1tCPmPSNdJY6LLboeC/Fx18cMsdJfLj+KCnlkx5WpkpY+2ow
	 5c9FRl7cvnpv6AeD1k13QTagZRBDRaKFIxhNHB1gmKERfs6QECD6F1RShHUcNqhvZpXlh
	 Nu79M+GsD+TUUXjiN72I3man3TRy3LmKqh3TIyvqarwdv25F275xe/TYl0xIghpEuCg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796992142;
	bh=kD4JR0sAD7qCfy+pCIV8qgsbJKOBLzJVDaRcctEp1IY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oKWyAgC996VqW5jdEm3hBhZ99aBZWTklns0CLmKOLjH4JxsGkwc27e1Aphx7j4UmN
	 tedVH4Ygi+tXM3GIeowlSO5mOeN4TPmAlt/pzy0kaSG6QAzXTzp4N6RfD4v2E7FvHo
	 UcgJfKljDSgU+QUfv8iYxB61EJC5Kx8VUhR/zyHWnJ5GOYHV+ASSJhlqb2WaeA3ULe
	 tqzJphT1qgVmQV9jEHMOMd/Hz7ZznB/s2Ht8lOrUpepzG3lUVHFmxUBiOvwLSem4Mj
	 X9IDw+sn/ot0XGDVlEanJeAgUesksPDjAMLda0UuabDhXLTn4QziKyqAwc6Q5ED9MM
	 SEgQZVoHXZRVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77EB060A3F;
	Fri, 11 Dec 2026 12:29:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 700C21BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:29:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6244F40150
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:29:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yXEnSOxJKtmI for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 12:29:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CE61C400CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Q8IOQ92L
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CE61C400CB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:28:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E242B4431F;
 Fri, 11 Dec 2026 12:28:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331181F0092B;
 Fri, 11 Dec 2026 12:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796992136;
 bh=kD4JR0sAD7qCfy+pCIV8qgsbJKOBLzJVDaRcctEp1IY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Q8IOQ92L6YZBNfqJD0VEMEO5zlQb4BN92e6PiMmYGzlqcr4mY289P1odiPD4wL3E9
 h4JCYw0hutjA1H+J8AJiskAoFyWOGJy+fEEKkys5nO3r9gfZWElYaXsbZW34XjU9TS
 mShG3Jnmobm4GwXzz/y8OXepqQn2biTiU33XeSfki5PXBXsdyrtvxp2e46IYPZafZT
 fzyfuVZsw4TVQVg7pi1DtGOyBCPipEzkudxQGfeG19/IvNMph9dh/OlkPN+uJZeW+X
 sLRG287BWzL0uaaJWXY7MQyQuXwXl6iBS5zN+amTHMQahfI3XOtnAmg0WX+e3wVNHk
 2nANsUYIXd12w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] usb: ci_udc: Clear endpoint descriptors on probe
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Frieder Schrempf <frieder@fris.de>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 =?utf-8?q?Petr_Bene=C5=A1?= <petr.benes@ysoft.com>, 
 u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Xu Yang <xu.yang_2@nxp.com>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, 
 Jason He <jason.he_1@nxp.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
In-Reply-To: <20261202-ci-udc-clear-desc-v1-1-80ce059844f7@kontron.de>
References: <20261202-ci-udc-clear-desc-v1-1-80ce059844f7@kontron.de>
Date: Fri, 11 Dec 2026 13:28:51 +0100
Message-Id: <179699213178.502074.15304356388549657832.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=504;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=FY0WfuwHljr+6/4Wfw/TmoGs+RUFbyGmFc/pjhodXRQ=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrG+yFaNmmpu+pXQ9yDMwgEqfcmjsJdhlLdlaYQ
 /tQvBQKIauJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxvshQAKCRAZDR20Zk4Z
 NR+aCACY9CwTdONnok3dLN5BAhvXkTD0c6ijJxpDiQtHltAuC01ry+mYMqg2lzE9m9dUAKHtLvM
 qYh1q18kqOdkoYjugSBceJK4MhfSSiPFge93ezaOiNjRzJbYu486nV7D7Npu4yPY1BCV51x9XHF
 yqnEWHwGMD+s443VVkIygCZHOrkU9ygeC/n5Aul7QOJek1U5KVrTJ6cYHwxe9npXK/NqDvoI5Cd
 DRxcf94X+6NjV0A13JXf2D9DakqJOjIqh8qSa7CweESx4RUds8oJzZ81G99jZODG93IdX+jHQ2o
 g3sfv1HNESynOzIyAQlH5ybuAGImiJkDKlmBSI/a0DSsw6Lq
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 14:56:05 +0100, Frieder Schrempf <frieder@fris.de> wrote:
> ci_udc_probe() reinitializes the per-endpoint state (usb_ep, queue,
> req_primed) for each new gadget session, but leaves ci_ep->desc as it
> was at the end of the previous session.
> 
> This can result in a board reset when the "ums" command is aborted with
> Ctrl+C and then restarted.
> 
> [...]

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
