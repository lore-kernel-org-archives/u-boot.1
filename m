Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB86606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CnICMqGc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhd7/Ifw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65BE38220A;
	Wed, 16 Dec 2026 14:05:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ARvxwF5hUjYT; Wed, 16 Dec 2026 14:05:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABFD082210
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429925;
	b=Ixl7baFvzz96xgMgWBDqtmJe+oguXuIPLPknmJ5cQzAkDLHCG+UIsL+zIHogPOImIIrn
	 O8RtX7fFD38HBXJZF068yoYz+DFRsTZWpqipc3IiNn2tU5ustage5E4i4DZmNPChdtjU8
	 c8qTtZswmFezdQulHVvYbWBJvNP4poYy7LJ8P7u9KQNArHn6zJTZyeKVs9J3NY/CZqDpA
	 k+hBTKWUGWKABuO3rmHKKJ3jlrc0CZHcfpQTA8BFoOJWFe7Ik9hH14NUX+Co7CiN0vI6/
	 J7FAHiA8cUhp0Y3+tWLMLKhF6db8m6FK4CPOF6+UCP0PD8PHNGqMOjQvLwh6UcJdntg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429925;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XfosAGwry0K9V3Am3JgpTBc1rYvaLLDiMCDTnj5mUe4=;
	b=ITD3qgcGn1HtsECAxtGSZQYahyY+uapX3hUGeYLMCq8RHJQQL3xFzJz0fbPFLEQ6it7M
	 usyO1nYmuhIUZF0X6X9NFgKVhhRI2vW5Ey6k5JR4+2gwLqh9feEIiLCxxGooz0sAtUN+f
	 ISA9OcTerPHfQLyf/jqr5SW2UKHJdFjjIjyxsHQiQ5Nac8kNiMa/O/zpVp1ADrxHiJSGg
	 GNsM6YYjxv5BmDypHo1wbL9V7QxFx2v4tGiDYIyz8nP1cwfZpH34rntq4SALrHB2QSEc/
	 7tqQsnig4uNMxb4nfj3Js644NnnEprTzQ8clag0RpiojXLUKcvaZyG3oil9//SRlv1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429925;
	bh=XfosAGwry0K9V3Am3JgpTBc1rYvaLLDiMCDTnj5mUe4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CnICMqGcPex0WbqQTIyJlXyV+shUo/AUIXnwxt/qLPOdyykoDn/nlG5poqwEIGxhi
	 mU9nQoCpqTNxeBWXo2UxqWtGaxOjSNVfNKOEdthE7g+7tJlhaZoaKXaYPiTeHDnDOM
	 Wb0yO38oSbTJ766JCW5PnXvjR/pGWsqoxloJC+Zf1hPqmT90LKKW4LtdPDa6rj8jYs
	 AABxSZaUPRXj6rfpjsaJ1lHsXUcKrpqeHinjz1Krk0xV/9K9oXy6m4ITJiMbz3rcsA
	 407KU1yLyVmg90fyOCQyJD6LTqzSC9ugOHZGaeqqGfbHraff3l6c8tFx0dMW00wX6Q
	 Qka4xB4ZE6M4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABFD082210;
	Wed, 16 Dec 2026 14:05:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E87E4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6473E60858
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gn1R3vgjgtym for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CBB9160809
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hhd7/Ifw
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CBB9160809
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5338A627F7;
 Wed, 16 Dec 2026 14:05:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90B91F00936;
 Wed, 16 Dec 2026 14:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429921;
 bh=XfosAGwry0K9V3Am3JgpTBc1rYvaLLDiMCDTnj5mUe4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=hhd7/IfwVqFT/7fVW+R1spy10uqVaSWK0mKpL+aYZ9GBEogWf/torMA2fdMFen10Z
 cbfbA+4tZanlSEgvkzhTff5wXtTw9rN0sFtuGrx4ssNWFlAVCKBNBWcMJ3/CK4m9TE
 mzF7B0uoxBAHaIabxC2O9qBU+Ng+0QS8RhZkSM22iaxJwJlALigweFnTF32Gk4xEn4
 x8dmzp8VUb5c21k/sGaFLSEk/KUdgONbD5bho2HyKvQoAeb2TwajfVl5RolUDaKW8/
 UPgBH43+9H3gmnOy8K/FC7Xwn1uJO5jVQ28F5kWWcd0MNP5lvZgkhfCb0i/h6jTYAG
 2ozAKs9sJSS5g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 6/9] tools: qcom: mkmbn: add Shikra board mappings
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-7-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-7-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987545.2855751.16252590635276412751.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=368;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=hXCX4+0H9uE/ZTByuUre3Svqq6m4HGSeCK2OQbpaE+4=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZjWI/JllF6Q0c4qUQ8jNOtOuLO2dPyPKpCX/FEnLa
 cb6cL/qKGVhEONikBVTZEn9+m3aNqF/taFWJ3hg5rAygQxh4OIUgIn4SzP8L8mMyTNbvZ05LeP3
 TI42znm/Dmje9P8s9cLZw0fgpfSXlwz/61Z+5Wu5Y1HPfWN2C/P/ull2VirsvOuVPA91Tn0wX3U
 POwA=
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add mkmbn entries for the Shikra platform using both the board-specific
> compatible string ("qcom,shikra-iqs-evk") and the generic platform
> compatible string ("qcom,shikra").
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
