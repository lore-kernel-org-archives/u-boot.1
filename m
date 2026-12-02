Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B850606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bFnnpoT9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/+15srS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C142880F78;
	Wed,  2 Dec 2026 13:36:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Sp2b2EEal1f; Wed,  2 Dec 2026 13:36:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B0C5180F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218605;
	b=Oq4xQHPXligHHviJKNdLgySIm6AIM5ADLigFTIKqfi28oHblLkJl5YY6Sxmqh36+MEjR
	 Lu373i1JmMpGsJjKjXh+vs/XWuj0mhlPJtOBeKdTk07AczCzKLKqAQfkPQMBwylfdwxz7
	 Qi5m2zNo6uxi2zo/LEKtaaVkKN03C1MjthyD/IIoc04rnnGoHaK1qIfQset1rwhauhEyB
	 cZvD7kPkwcmPDQ2WNZ1v7HCFArLMsvnkKswENArf0Sj9VKVb1bqv42JEzxvr9kxhXev0x
	 JTk/tsk+AZH9VvAyTt4+vv2xhm6d/Nggile5Wrj8p+TWnmnq2WuuN9QCxY4BrKw5LzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218605;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rbVRTi0CIXfDGrZaPpzR6BC3nuRk4xtd4F+65IWI+cc=;
	b=W9CP+qTlijqkTO9W3atHMGs+vdzaFKLDsADBgbFVe08huHMHUvywQ0T684E1W+WcUce1
	 /++jLM3dQ4Cncg29QLGnXKmRHNuLE/837D7s1eZhaco186yJuAbbTHZSrmWqTRoUOGtLx
	 zJhNNU4CqE7oKT9/vneMpUEXpA10YOP5A+lggRlbKhRukz3VmnS1qEJqgOjTU6ZWreg2K
	 pqnyJQQqxujzWhgD61Fl6XxY7tysXWsf4T1uAEsn7Nx5fl+bzJVRF1OLkZjfwLY6DAikP
	 dLkWy1/TiqaXLJVNriW9KKkFUyW9XmAzdOgb4YPAO2LuMMiORj0BbeP3H1+UVh+t3tQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218605;
	bh=rbVRTi0CIXfDGrZaPpzR6BC3nuRk4xtd4F+65IWI+cc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bFnnpoT9pf+W6TE6XniidSkJE1fK0eSwzE3qF4hr+BuoijttXwJxhuoYI/Uz0MiDb
	 VeOXQZP4/6X8Fv+YbVl8EuFS/kPoFr+OWWO26AIMtCp6xBt9CxkXZeyFz5YKLa+Ls6
	 hgiQqAiZoN01IYLg8x0zcTIS0z3n88ywrMuS6glQZ3bh1ZAid5nGQWP5WW5InyFnaF
	 Nl+El8jEJpxmK57vlE79Rv1cFAbJ9Lp4ATTsQV8meOoYNAZjEE8jJZG/+3ZYqVowtX
	 QBQGbWDagreqCeNKdF8bwUZ6Hld3hPmvixzS3N1NWPOmgC0kfKQWvuUtMTUKAHHex1
	 /Iv8rPOwENrVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0C5180F7D;
	Wed,  2 Dec 2026 13:36:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 75026765
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:36:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 66ABF6078F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:36:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 668VpXyNBNoj for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:36:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6477606C2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=h/+15srS
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6477606C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:36:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B2D0744389;
 Wed,  2 Dec 2026 13:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAEAE1F0089A;
 Wed,  2 Dec 2026 13:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796218602;
 bh=rbVRTi0CIXfDGrZaPpzR6BC3nuRk4xtd4F+65IWI+cc=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=h/+15srSdAlvlHUDZlNtL6LT33rfya2C1wxscMH9DO6i1vhoRySiHgp4r8nZXetqo
 avn4MDjG38pvVAZFtkUw/taV5X0tyGC7F2ddlpADE2L8PZgDJOwgfq8rW/hOqQKL/h
 Gd5s59QLWqtThcA3RWP2wv7baO4ShbU4ZsJLTSKBXGqkaQZ/TJ+MI/a2KCkdBq8IdG
 97/3J6l74fQG6DTBawFLzHVYO4cdAUppO4UFmbm0qMKg06rNDmiMQrb8Dm7S4SMaBo
 f1k3dITULNgrI9YcbKte0DWwuu/GqDgfy8zoSCaOXLhFlQ+Wfvatyuvp3WlUNPtziS
 QH2vtPRhmvyDQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: u-boot@lists.u-boot-project.org, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Tom Rini <trini@konsulko.com>, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261126-libsparse-fastboot-v1-1-fa1f13f5cb95@kernel.org>
References: <20261126-libsparse-fastboot-v1-1-fa1f13f5cb95@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: Add lib/image-sparse to FASTBOOT entry
Message-Id: <179621859610.1196772.7736537654056186683.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:36:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=414;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=58DlUOpYSvt5f84obM9bqcC+r1e/Kb5T7DqHlHWfSfg=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrEB7na1Ky4WQJcAXN2AZyoSPCUsI7jyjUOIqNp
 SbEXQG4X3KJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxAe5wAKCRAZDR20Zk4Z
 NQuiB/9fwZApaGBmzQVrNcRLdNiJtEeRXTl18twrSw7k15/ogLgf8y6KMwCXM1t9aRUQhX/4lhS
 yDon6tHS+jKPmLpv/PtiShCFFnGJhrKAIhgGd5pdU+CpVTYvdkL6UIvKztqM2YLWzuBtNuMZM8I
 hZsRG/xdoMmhDWwFBL54b5nU0t3H2fPi0Gai3YGJKMmf5Xv0oUVBSrV4af1Tc46aUUyDHAgfAqP
 0sc+SA2UmK3yrkR2kztndTdWmmsdikFUxGIMWmYYbFAzwhcTOhr0FkgDMZungcnj1R1P59SRe/7
 dpjCNDxzZq6LGAkPnhgsQD7UB0VlWM2ZquowAFIfK+4WTQQB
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 26 Nov 2026 12:19:01 +0100, Mattijs Korpershoek wrote:
> MAINTAINERS: Add lib/image-sparse to FASTBOOT entry

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu (u-boot-dfu)

[1/1] MAINTAINERS: Add lib/image-sparse to FASTBOOT entry
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/3bc50ef4229d4563dc63e1a0eae404948584cce6

--
Mattijs
