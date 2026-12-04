Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05175606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P5ch4MmW;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=P7/lEZ8/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D720583C0C;
	Fri,  4 Dec 2026 22:19:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m77WtPHNtmYa; Fri,  4 Dec 2026 22:19:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43BBD83C8F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422772;
	b=EoG/hr3stAL4jgbCQJx7d+HaxMBTDHTw/WtVP+QET9ODzI5+q/6noSdEo40RE6UDJQZ1
	 G/M0BpsgofaeC2xdIkZxRr6VYsZMtEtIv07fhYiQ/ieZqJxF/P+rZYUSVB/vuTBwQxJzk
	 c5M1Je888t50XyiYu8iHKkF2YYPLs2HdZvdItF5DKwtQdixImFanK0WXUecZcAdtsSonf
	 N+Yh4lF5s+KCISH5UXC7RewXMGKJE29cQcFlYAq34RLBsDboN3PCB15oyb14TSrnOqKbk
	 mPWo+c/hUjsHtW0+gQ2rb2k2verOCuZci4sJwh4clLaCWKIAO54yLaL04K0juH/pyag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ipWPuBw1eHPQSgTc4scpf1qZZulkClZX6t1cruKt3AQ=;
	b=HC3o6J9thm+McI9my+1Wh42xTSxGCnfXZvmOMhuBEV2PH1sGc5dJlQcRsTAvBSvnRQU/
	 Fz2tBHV2AemK+nEuqMZpEQh5gbLgGgaNmB06YI89zMrWjKyNHrayspMSFJLLLl0AVCijX
	 gKbA0byBe6FRRlfsjYKPetDN6XJajX1lt4rYIblYTltwPtzuMn8MM7WJgdGZ7YgCg51BC
	 l3c3JN7TkxR8rlov+0SuRUKCQU5t4rVFo2gJhxJwnKY+JQ/pUKv1NeXATQzbnsZpbKXhL
	 GNd7b5P+j74EwjUF3PwPTPu3oz1xPZI4lsOVHnNsEkrihFNQC0sjdHMgFvUJr29aq6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="P7/lEZ8/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422772;
	bh=ipWPuBw1eHPQSgTc4scpf1qZZulkClZX6t1cruKt3AQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P5ch4MmWJQWqSXnMRI07mcOiLtC8zkMDo3YAjParMl6UFLGwS1jMKWGiVp7JNhNPr
	 sq+NyFFePyTTMaHwO32MhoFmEUgi/rLhksG3Go3VLcr4DIIwaDUEMTTysdnpQkQgvu
	 8EaAoCCtGjNzck2ARDLl2LPfsbil/Y9cyqS9oOGq1FUVHbmKafPG7NyLsz5RIFTw3B
	 qJqbuM2RNkNN+Kozhtez0A8Iv8HRlRUwUJdfg6LW1/SNk8CSPcMT56F0b4caGGMle0
	 yM5kirRiuI0cnpaDpWDWE6PVYypiPq2Bj7hZo63nmGnhBLiMonw5AEhnUnnB26NCc2
	 NBcPEDVmalFuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43BBD83C8F;
	Fri,  4 Dec 2026 22:19:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D4EE6A0E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C3D1283C0B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oFppbWhSm608 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19F4383C64
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=P7/lEZ8/
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 19F4383C64
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:28 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-4b8587b395aso919788fac.3
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422767; x=1797027567;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ipWPuBw1eHPQSgTc4scpf1qZZulkClZX6t1cruKt3AQ=;
 b=P7/lEZ8/7bddGFIdf/S3WQXi91y+geNh/PLDA1KhYaNxbbP+QfH3ENkDuK/uMkpt1B
 UoG+FqZFmGzswKOvYHlLirTZRRvTciLbgSOUychIsgBlEYsULa7twlLhoF71DmNuHAUj
 V/nma1sXbJhq7l1+0RhiKcAtm77QilqiHKTBk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422767; x=1797027567;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ipWPuBw1eHPQSgTc4scpf1qZZulkClZX6t1cruKt3AQ=;
 b=L2ErN2UPN4r78pg6XJ78rZWG8Et/x+XE5WtSQaFKFBqF5+aFacbpH5uCSRHTXlqNeL
 NOHxo14b2LnYjaNQv8vGPcov1i5UMxxH9WzpPGbwsoUnniG+yOoMn/d3MVCQ+q7K701R
 R3ru1tDIWO58MazEjwPHcI5A29VZKR4YOUtB5h8InIYdarP8EfKne3BDQ+gysJQvRS8v
 ycSH8mLzWNaTTBOGqVFHNCa/0tYDeGdICNzz8r4nSGy6O1Xmf12ZjK+zaDra0v6y0aAj
 kmZKpJPi3VLPHNE63if4BBGX/6otULYmHGwVRum0cDkHNgT7nSIqTu7eeWhnGyPsRz37
 3Iqg==
X-Gm-Message-State: AB4q+uFipQbcgNlRdCf2dhWCPk7DAlhJWXoWQqf+H9cGqlvfk/En65XT
 Xg+azgvBeXInG5izEZ9ljdqdmTQ6J81tKQgsKEt2v/ZRY/bElO6QQDi/LndFoqofTNk=
X-Gm-Gg: AZFdTZdY0oQ0yxL57/PZ9kjk3f5IQBhd8vojqNIA6ymqy104b3NJTY6if34M4ZAH05I
 h8q6Ttnqms1Q3UxZ0APRoBE2f/0BJb7Fh14yNBpOhdMV5+8NlZ5knauQKeDE7n6wZzXWfGerQCZ
 biB2xo0jIZF5V1k1GLT58pfw5pIuAbzQvxkBXuNxqYFCxsLXpldy18Toqik7tAPp5MtTMsCN2s7
 mBBoERSNFxbaBOuuwIMGC/JHLhS/Oz/IgzHHoTTDIILn/eAcuKSeywqh10YMfAeljvd8GClCaR7
 ws84tMaFjuzE/o7SPRaheHs06ThzKsQmE5fzQGp//jT1XpZ8IMEgLhgpl5+pwHYzUqJKLDg1hzl
 +uEOa/T4XPGBQNEl9r6weanEjJCNw09XA6/Pm+ty+9Y3orDkoQayTFNIyi3lY8iSfwax+XDrJFb
 GgYxfAYOrKjqMM3vCrsQAr7HylwmGJXp+fGEcLo1b+RuzWQKAjR5zWiRuu87alqOEU5cLcG9Gw9
 XNB/a9hDtNrlRePt1bUOLk3/bVq9nJA3C7Lcv4bafFN5x8prfyJq+4Dge1b5fkX4ziIpgTUyUHj
 +zbKggMVar6NZCevWnG6DPjxpdLweKWYqpBbzlfIlZpU7q5JzPpuUwoeC0Ncul7u/jYCKydfu79
 g7d/mwBIj+4djw71Amq4YmI5JogYk4+B/zi2VQANpxN8cXCz8P4dONoF6uDX6+I2WFy5Guweb1h
 Nc0qVbmgxkGhnwR96hrZm41NhSLQT1hA==
X-Received: by 2002:a05:6871:368c:b0:48f:e21e:1e6e with SMTP id
 586e51a60fabf-4e3d7ac1f76mr3237303fac.49.1796422767570; 
 Fri, 04 Dec 2026 14:19:27 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:27 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, 
 Daniel Palmer <daniel@thingy.jp>, David Lechner <dlechner@baylibre.com>, 
 Eugen Hristev <ehristev@kernel.org>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Hiago De Franco <hfranco@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Leo Liang <leo.liang@sifive.com>, 
 Mario Six <mario.six@gdsys.cc>, Max Filippov <jcmvbkbc@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Sam Protsenko <semen.protsenko@linaro.org>, Simon Glass <sjg@chromium.org>, 
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Tim Ouyang <tim609@andestech.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Yao Zi <me@ziyao.cc>, Zhuxu Ran <zhuxu_ran@zohomail.com>
In-Reply-To: <20261116174340.3488324-1-marek.vasut+renesas@mailbox.org>
References: <20261116174340.3488324-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] sysreset: Constify driver ops
Message-Id: <179642276488.2436782.6136254612879645085.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:24 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 18:43:33 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] sysreset: Constify driver ops
      commit: 59a6d6a230767f43a5124068764f0eaa65e20a5e
-- 
Tom


