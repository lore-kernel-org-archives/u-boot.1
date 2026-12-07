Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35D6606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 22:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aizi4O/K;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=mrU9k2KU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 909E740607;
	Mon,  7 Dec 2026 22:02:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G66RqC0z1xTA; Mon,  7 Dec 2026 22:02:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 47D13405DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796680970;
	b=LBgIisGS75sfZlgoEHB/33yUggTS9QFg0iOh5MVt7MLmMGQLhkBOoQ/MMlhXnAykH6TS
	 kvqKS6E+sRfWQK0uQBfbkfgEMDmjFC7XQ/hPm5bs5mo8WkBenAXDA+quo6/m51zIAIWeN
	 sXSeT6MXDElyLdR+30SShju/qbsIoNQ/DuoDIYKZ/+lPq6Hn2qMQDJUDjZWQO7ohaBdPt
	 6cx3+o68YVy/GLTq1gafFiG4S0xt6MG+KG2EnWcX7xmzkNA6X9llXfn+Ab1VyhmeU174A
	 EsHLnXyDhQff2E0i4YQU97DURqI4Xgqpz52n6TQTROYLMxfAu08fWZalbxEkBc4DUhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wtgm6S5yt9JNVM25ioZ9RMgMPsfd30+y1I3eWP24f5A=;
	b=gYmC+50Q/H+DROjx3LfqPw6N3MxvN4OIhy66ZoH2HubJMqDYwib0QfCPi+qVA0AtdMKP
	 6VY/8ASro942LnPSNSndqs5xz8zuQoqkNXirVmKUy64Pus//mMpc7VfZAxvb4V1api5fc
	 tkqw/P5Rx0zbq2wihPYv+rkpmTFkexmAao1o8j0oeYFHGHCOVTvfrF5eCdaoXGGgcr9gf
	 KD1M7S2bIrJ4yQXl1aNOk2Q6eoj7Dc0NFNOokGCM0AM26MYq3Mx56kyyQCbrnwW9YZOY1
	 ymbGagyYldtnTnJgIfUbDjGDi40tiyJLAo/hc9gik6L9xAsMzNb59rxUDGT6qF6WOtg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796680970;
	bh=wtgm6S5yt9JNVM25ioZ9RMgMPsfd30+y1I3eWP24f5A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aizi4O/KeHnRwKIpXO6E0u98DcBGHwqH+9sdLv2PSjv300rH56FCqo8sIco1LXYoQ
	 MFJF29gX4DyZNu5fDOhFvkwTs9aogzYeCI9jQbij3gBparq1tzQjEMgunq52iXV6/H
	 vwJcNF+VB3/eJ4WUY74C8Ub3FsacaZwKrAIYsYxykpAZ3uFHJSoz5gMEzXIfYIgezt
	 ZVWfP3LNTyFhACNGNLE5SuCkal8L5jDM0wATJoolIVUJDcmbxqUw9doq0IYZ5qsZG1
	 Vy6N//Eup6rXXWk/R7lb5Wy7G5YW4MARoxIbFUW505swK74arpsfkFA1afHlnYB061
	 bqbwnGLWoQm4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47D13405DD;
	Mon,  7 Dec 2026 22:02:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 56B0525C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:02:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3EC6560648
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:02:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l7pJEzKGv-dd for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 22:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2699A60633
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.227.15.18
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=mrU9k2KU
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2699A60633
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:02:45 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796680962; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:LuB3VqH7AZ6IBWNm2y2bcpeNuWGV
 AiNC9rUaLGOgPnX7jofURE4TzqOsCx9wBReZBb8ZZA7Aoz+A3suz0bitK3j0jvhF9lrUanePjeJ
 OqOaDlLjTJ+wuZslDJ6+R+Npurh9cet3kG7zyIC1vRE5hggpQ+4v98I1uWvw+8z+I2aNYKF3r5N
 rHWZh3wGY98ti5Zd+VIskCMV2ewjULTgDL5/xRLK9ywDaZZHLHfN90+HE+Oi5k4jzKi3JI65hHb
 DhPlLgPpY9B31mcMvutn2vku6Bcq51h2dDqoiW7yI3uCjZleq9N772DU05BboYqrRhfHZXh2n2X
 hwNTgmXWnUSMPA==;
Message-Instance: m=1; h=sha256: E+NwyeAb7OwfarYUI/1LzWW2zCwC6ZC67Vj9+4F5siE=:
 hZEYLEs8wR/zw8lajWcsLH0ahqxat+N14YJrfjSd680=, sha512:
 wtEwh78RFm6zwPRfisTs5b1KuS3aokS/Brh/pbBanqEK1iAY3651RT8lYC0gpvnO8758G2DBvBjhT++ywiubdw==:
 Sm6o8DkHEYlDCyPDOl+9qSLU4dRNHrUMkn741OQkmQuNkuz0f1T9D7KBUOWAA5Ut5qBg45lHqLDm8Y0ildAXOQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796680955; x=1797285755; i=xypron.glpk@gmx.de;
 bh=wtgm6S5yt9JNVM25ioZ9RMgMPsfd30+y1I3eWP24f5A=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=mrU9k2KUfZeWMT3AmPET2R4hOyg/8keRxFY+PXFbqzhb9kECWEHbHfnan4q/ASVh
 eCz4W6pWUuuY2W1DZmKjf/drkPOEUTu1F+DYD51Prt3QuvBXEyApzHWsloWwKU6Ut
 ZIXHYQ+mlIcZownxv9HC/cmfF/J8IkAbfGeFMvozUkJBAzGTJ+Pcn8KmsHWB6kipD
 rYMFc2pztod0BRUtVS/YOyhfoKVKORafB4rxQf4f9FBM6nQ7Vw8p5I0a0dNL3YdIS
 0yWYRbcADlLOyh/jG6eeIko9Lb1ihUoMv0m9lXt14f+eIM/6bCH+KBwGPwyxUd+cU
 pNeXyPf4YPVFe6fHiA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MOiDd-1xoEtQ2SfH-00VSpd; Mon, 07
 Dec 2026 23:02:35 +0100
Message-ID: <72d01287-9f86-4d71-9b5c-65cff7bb9aab@gmx.de>
Date: Mon, 7 Dec 2026 23:02:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 08/20] LoongArch: CPU assembly routines
To: Yao Zi <me@ziyao.cc>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Tom Rini <trini@konsulko.com>
References: <20261207180800.860744-1-me@ziyao.cc>
 <20261207180800.860744-9-me@ziyao.cc>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261207180800.860744-9-me@ziyao.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:7xYTOJyookpZz6uttgm8XiB62GFKBlj7VnSCdRXNiyVnuz6F8LD
 /kCXhpm/KHNWdHS27p5nXauG4XjxGGx9G4HA31WaQe7aV2stN7kiR76zNdwkGQg972Rwyci
 60cTvLA0bkn2YnfJ3T96lkpXNyE6izB5adqdijy+Uu5t0MCgGav1W3KKDl0UNJdDIf4cEu2
 LS88wYbLVzwZ5iaRU2jZw==
UI-OutboundReport: notjunk:1;M01:P0:k8zgry/PSmQ=;QuMpZ97VWv9F+HnBqwV5oovno5x
 il0cVM6C03KuxPv4tE67+aIhSxNO9RBC2Ot+8u/pTRogVhvcelIGATG8gwoVXK//rTks++NJC
 2ABzmohDSzMwk3vB9Nl8j2TIlr5NfIrcKA13sDfySU0i5VpoLHYn2tcWq53E+kibKb5uySzN5
 nafsOtLILYMyDkRje90jQyRSzsxG0wFyILYHCc6xGE/yJLhs/OQvmOIFWIJyeqUxYy8Z/sOZd
 1125WgYIgplH1dfedc6ZvIvWVeDJqCfxSNLohXwF9HJdGYGlbaHKpDwOFoAX/mCKzfzO2f029
 YvUg78m+zz019zOGJEgr70yucJ57b1/Acyjn0e4Z2a12x1XLMh2e9w5CNupND3wvWoqVgNSSA
 Px5bR4MVnFnmomNDEQ3fOHchRPyRAv0cqe/IAlQIfOri+nabh/adcd2PegiOBMSb5uzCVLATc
 O6cMQrZNMIhgB5yKEfFVA9BnhsCeVrDehyr1Bg/lVBZj8RLRZKudIO6CaSsbv1t+CPgsAkrDG
 frRsk/CXD5mcgQD9iF8ad09q8jCVMSU/wbFiwI1mpHj6G/+OpGF/rCjIj4LAFyWTA69yZQgYH
 XratLEKh6DzVTuERLxorM8qBDJZFxzHIvu+/sJQfgFGcC6yM1Yg+w2yAZYgHEvCkamAmfZabQ
 1yEmDQFQg4O54IrKQQLFRTAzDJLaDrpP6iN81i2kKpfqzS8FpW2MehQwhPbHyUhS+uFSqBLd9
 I7mtHmo3zZOfDl1Q75XVVIw/rfoqrLhi5WvxP++dKBnIzi3lAcm4jPcOy4FlG/m9sXmnwWh3/
 Sk97onkqThtaR2yTBTRXUUiWR8FsmEgBgvHJWhISOVGLOx6Mf+1FT/kPiORuvS9EXywkp5IS0
 wCo0Lbm+oQZ/M13H+XsKA7M7BLshCpny0hwxkaBb1f+griYXgzIrLAlg6jTC9sSwA2cQm+xvf
 PPLQ9Cg7g2oob91Qd8bg00ibsbIKCOozAUeSggiCZLcGV2eyp2/yIpQjvCSgrVqHFXeotL8Ym
 SuqnzMXJUnIF+Zi8LYrzhTrCiIM9a24B3zYeZktgRwz47zFaL9sHOnDipF45AON9hXu1zJIJn
 Y0MTZS22NMkO8gEJaCoSfVUOOkwUfV8dh/4CoezbF61j/fH1vA0P2gF7sFf1P4AUdrMgQ0EVu
 vRFWhRTAbJYSuVtrjxAH/buWNjBQGqsJL9QdwcLxA3Y82vE0T+BsZ1KBerm3+xNmchG0aaagt
 Z3dlgW46bfVFFkmmhXCCenZOojiUU911VpMbCv1OEoNaNz66pKVZ1KFhS9KWhkORyMLmw3Bu3
 CJNPxQcHsFBmVdUmak7VrL1dvGiJRwEF+D5kyXMKSv2gibxGsgKt3wC63JF0UO1JDWQylg450
 PoVxCgQLGIAY4dDSkK1o0MzFP28TbfZBPKEF47AWfj1RlYUjSUW83GZPW8FaKKpCTH+FsZvpd
 CQf5W6g8XLmzf86QpdRl/iq5xiQ+HFtaJ5Dj3ErbNdpqDjUbkCF5yU6CDApbbjgUEs6iwWqo3
 qnlJD4lHBsV20kXyBPYEQ+DJoSKQb829fSGyH+UFTVgfWgRWKQq+qyqOZq1tZn3M8ceJ4iA8C
 qB9VnT5Eed0IYdk56LUXU3mUOOqPSylRa1c1qqGKd0WelIG05Ix443q2KttqBRyh+Ij2geLU0
 exfyutzs6SLGgtoqzRpMnvzot4W8pGwhupsfv77bIy86z8RFcnqM4cMh+p/CjYJDkFoUqQ0Cm
 XJ4b1aK/9y6TZP56rsvdaa+jayWZoy02v8TxhHwHwBVCrzVGoqg5yPv870zyz968N1zMT9zEa
 LNUdxaurrfNIM/Ehl9uszos12nNVBlYnXUpZVRB+7sl9yFWOIY53EFhvWIUVVplCFIm9l8jzb
 Txdl7569p0z1183WZVuR3ZbMeTgXfqlup95AMj+xwVP5rx39/aeAVdKO59RgOzxZHUSLSOmpV
 ReiQGX68OWOQunhBFk0McpymPjmcaOdBBDLXSpjvSMDcpVC2aJWbGm/KEf3gpEPxojI3rwb8m
 kdWcZ1C3FJ9ewqR++AksGTE9ZhwZDVxHmuK2IEe2GsWSN07J3QYhTO8ekq46KZy99Eom7MSso
 tubMhbHM5uLGfyPYjDXSLnbXdmdOdY9GSMEoFXDEg2iag3TkY5EbFmd8M9mO7S5lP6OsU7L4Q
 v71J3YMkjMu54HKiGyA7xfof8FbrdeTuLRFwyT8eZ6RYXAU27otoz4cJDhnDCXqXQj+D9Ta/e
 rtUO/VrPf/2hbrbnKhyJ8so/2qsuu53p36EnPFsMIaDkUHUqAEfUGTl7UMeEHYp8wP9XKozbl
 bjVEkz68JObhdshFpnbR2AW9n5zLUjiuYN2MTAVRngbl5iqL1MYzQJ9JG3McsukrbyrSLV/46
 u0pWxF5t2TJVk71YoxVe+TNtehciIPiu0pzGvcOcE8niwN43rxx8plar+jG/A794QI5QBiiVW
 6g+zQNEQaR3aTn8LqkbGPCU/FH1YKrKldRpJ7pbsRbB/K2D7t1EuG7y6Ch5ui33fwInP6cMy6
 q9/ab6yzvIirPrOtR8yEVqxwSWY04NHuMiUGrONrZXwvWYtsiLwBBe5AjuhR3H1aYhNT44VTi
 DNdk9Vc1uqHBrgnH6uHaX30tDjaWWso/K2hAaungBwOdrdBKW+sowChHBQbaFlBkpSp8yqVO4
 yh7ua4JQ+g5G2jkp85RJUbETeAyY6f5eVZjYfpM4V9dZiAOyGkthjGHBVh7vHlNORWYWQk3Tm
 eZeOBVUUpMjmi/cF+Cc83trK/dDOnbtgtz5Pft7sTCt6CcEgoJa4qLtk1f3e0/6zflob3OpRy
 5C3rRjfonU8CcnRK6ajwbCJnG/pJkSJ/TBIE2DcvNsxOfmVR6EhwReCNbOtVqWUJi2Kv+buM5
 knCtTbh2VSSgZl6DaJ96IUZEDOZLGxMdx58CnfTRT0fq8QcrEbtmqB2sDe89ONw+BPKkrqXb1
 0EDvF+IrEEbWzeDczo6oTmn644YKeZorbq4D7A2Xp4+6U1mw9K0sHw5B9O/CuplpnELvOIC69
 wwe3OZmM5IwEgRvhEmeq2ANvHwIzgD3Zo+qB7NrBiZytggaiDQWfvPOCbkyGVBtT+hw7mUIyF
 VKbC1pispLYoY6oP2yum1lx9Ex3JBBSVMV15OT66Movg7BPYqnYehGtrLcrooNTMUBqi5vfr6
 r659k8Xj5+l5nZr317gNxLu/BAlP6zJYyAI/XBVz3et5rTd22xT3hSgx6JiDFz1cwU2eQnFcI
 IWLQaFE/P8N55aFuKLW4STf40c6NJkyfBDJM8gGHFKzGL/KHqBegWwOFiRgjvKeqPhO5pIrei
 7Y8V4HiIIedzax0EJbFo601Pt10xbiNv9mgws/5O/nTW393WD9/rQzUZZHTlYl3dGzcibJcI9
 NAL9lus7fGeM1rLyfpQbRlI0VzbD4VJMdaNu3ThKg4KbTkTGgRdGp08hjI0H9TpPKau4WvftR
 1gIJqwz4e7wKwYFeJtFCwgOkRKpWkybRaDF7wP5Of5q7PER94wFborASClBT3k82E+0LpF2CX
 pxSjbD6TWubh5zMb9v/Yh2GnOwtxmXUX3NYKHo7gZ3KiVvq2MV3vE8G94VIKCBz+Ha9wfUNhA
 ney4X2YSCkObHc0qkObojkb9trm8+CFGtOjicg4CEWc6EOCaCSVDHzuvRJsD7PjGua9ovnZfB
 Lqv0MRsh77Ys5/cX8i+4IYqKfXR/AwjB/LGV8XajbITqBlTSfdEF2F0B7952qvXmoeF5dSSDc
 mjbiXt3lIFPw9qNgnUp4f/j6jjmwH5C0u8eaeVbuaBtbwmSc0ViOSX0L8E/LDu1DgA6cQirng
 3WNM5CFcryanqi2/s/B2Ow/baBJY/Deusg0dHYKK1aio2VLHEjTXLHINrtFLnlN5ovV9nHxy7
 3KKlSu4wncvIMIXUTVrzZqLzn+peDEf6tbfXXVnNdPE1WW245nhVVRCpbFLVx1kNKpoRpup1T
 zVVfv0OOPm3np5AoGpO9JoOlk2Yrv6vi2somXf+PfByU6erjrScYd4RSRLnEr+8CoQRa3i4UE
 pBBxJHjrrxG9zWWJJk67XtDWsz+KaVKHyzaIkQ4Ss7pGLjE3UKlLgwpKiuqgsjLJT1x6eteON
 q1JoU+wiqdIoNsCsoIK3fHY5iSOJZfLiQlfrUvVyUDzjTtVOduQtN1fYl5NrWRSInCcS+C4uA
 0iFkdpACQLHGIxmSBgHkzUNq/HHKZtrb4erRQZkRk5TAul3yiIhK/IW6E+iq9DiqT+zlEozQi
 OSMKcPA/mvWVC6JMMDGAPwqEwpYatJ3XGh/zEJyeQcp5S0hKegXi1ATAi3Fk4vOl8OVHggixg
 feyJBf5irWQT/Q+ueK5gg97l7fqAD8XsU0p04xbqLvRp3pfwCA2pPdA1QANt7/h1kmeyh8A0t
 9O6Mm8NlXM1+uUmer4wcN6AAfgnwpG2DqvQAz4iK+FHMq9F6C8DozJ3Dvcg0eJS/EkSwLqshX
 1EFc/LfP18Kw/Ek4AWxZrNd3cehhwOJ33MM3to+e7fewRVj4V3eHUivijyQU09gaIUR160NzQ
 sk/8tKMA4To68UYJ1CcY4OgCUCv0ovZpJwc5fOLGjTTAtZ81tYelYgAUWj1AcKqFozTlUXNup
 OmvktTzcE6FzTloPnyGPjLcBA2JJ89mzmTzAlBWPfH7z1o6R4BPSrVryfHkAmCGRthbn9JH0a
 40pSU26VJKnIQQ3xtwJhrMnJZSyjRIbR0g2XXrM91N0rTOIRLU6fE8YoS+Y3S55DxCgnucjMR
 fHxb6aWwIfC+iNFI+BaQNaGd0C+mcYXmhiOSzzBvr48q9a38U10/sOIEiWg69IAFX9qxKZI2J
 OLSFjEyWqT72ip1brGV1MsXLIMvajrCjIRg2kBxCgKSlBsW3cGJLPS9fsfOfAF99habsaivCW
 5NmT5Z2lwagoZWpufPblq8y4p+U4YCFL7qi0XdbO7OyT4WJY6+wTgLjOtFjPJuRTFgSOW0lpI
 RzU0eMuBLU0ysyj+9/wSTdgEAOXRWvx3Cjp/UTERo5TIGpVdgom/zsJpF2tnDkNxOH58wVF3A
 IwJSTtnF7Z/eb50DrVs7Df3+MV6RcSC4eDIX5+ZxyjS8OqFTlcVfERpknmHbKhvg4nIhVwq7C
 2JBiBTJnOHQObQNdDRgwk2zGC6WxypHrDub06nkdZhSCgogIdjvyScW0z1n4KR/lT+mNFqjaW
 W9A79Lm3zEzc9UXQmWzivLuZWku6J+pmEMuAD4iIp0tCJW7C9DZI0fGGOxAtwDERxyK2b+Pv+
 7QgvZ4PCTDnpQYHenlUHmX8KUlXFhEPzETXso9hOk6+QyE/eu5+R1JpIoHQHBBlPyrKIe3I9R
 MQH2zdo810EL3lhhPnNvbG8KtzVQRNqVSgx4CInjLwvbW0/XKBozmc4SCRJTs1kaVZfYeCw2w
 BCxjhQ/5On7bqV5BeAcUAVc41x+QM4fKFwGzgDYiZDiFTxhdsZXzQZ3u84+CgI5K3lZRwk/NI
 xb6/ObV9KsOnCTm3hHQ/6RTTOXHbF9gWpXuZ1LY28TlEMtJoYZ0TjU4XIPeS5HALSQx9DVahd
 ARbdyiDNhwoIDwC0rjbj3RUHWSiHaEIZ3C3+LzIZIfqVLZLTt53L1N6DrIUnSdaatagb9mW9i
 QfD61SPbxlMTUWqtesy0VOKdJqaLSnDU3Swn3O23qpsrj668wG7BhwI9SuoiJRN6BvJTAqRmP
 xG/Z4kwpu8uoTAd5DweDigBOKrmj4o7QWr6TWkNvgN7KCUIOoHf17nN6P+Pi8m+9QXV/BFhQK
 DvhlOXKpjlDusuq0dIdl9mU4pqwbArzZXcYLbBO/r8LMjQsqvBKsRgThejqwFQWew8m40AabG
 HdCZO02TphwdG0oZcpVwBZj7C0SAmpdpl+n3eQp3xDHjxVQFOfoxqK916jwD8oY0Scga7cbgz
 J7oxoujMs49hJtTbuGq6v489MSbyb/hUZl+xXwrIKyfZBts9OEi9EJ7qRmiwK10jTyumGLEpL
 BNgpMqmjJaGzXzmfH44nVbSLFPyHnpjbkmPozFkvwlJ55ghy/+XnS1/o4c1sLVBIeIJsredJ7
 JMbdmx0KIuBy2wCNpVGAChnMWsvg93VUE8PtwINfG19R0wqGdWyHmiYW5hk9gEiOQpEpBVG7N
 ST63r/J/PvRKADHQ9cnjduuNgmxffzRqueVOY7fo0oHOA404ckVBUn5TWZXYv97gNsepknjgW
 9mFfPU8rCuj6lJ4MSvlrjv45RhlepZBvSvK5FmacweGPCo13YMvAR3U4zKaw7jRCYjsZd7KyX
 Zz9aMGP/YHEXRvAQfjwCpPtKQvLb32njHZ6mi16K1qx20NuM9CXK+nkS/sD9XYplvFhkEugGO
 DZF5L70yVKbuHCktwJV/ZoFFJdecA5F1A8yTIX2JoFGGvz+9jXjEyLxt4Yr2/rAH0ASXsck+j
 e9L94TnoXkWgIwyowW056qVdqBhIcfwcRYSmITc6KPmjSiHstuE5ej1xwiKrxaevC9zZaP/IY
 ue2GWPki7C7wH9GYQqskf0bLeUCNomI35L4VxS9yzSzoHd3W6A3LQaahCOcXJ0TsVIXgXdx1A
 fpdm7l2ZRGMoFq7HiVL16wxOpXheJ0QjsJJ4GfErTKuSGYO7NNEwZPfJSiEUGfnfbtV0hpaw7
 +eyGykNQI5gUR9qUjMjG5H+PgkqgsetgpQexrXVSZsOPKQUyXmdfC/i7MezApromdYKyARiFj
 Dg4QpFqbkAZqReI31kK5SHQbv5usG65PE0b+rC9lIWWQUZHUgKY1Xeogf3X1yGMyl4mLJF9/Q
 BKKOj6xB5cc8SCQm7/cdGZM/Qiz95lYlNHzDzPxqvSJR5Ppr9jz9W7Lgy62TNN5YVL1cvyCTD
 WacXXFgPM0wn9ZYIAxjLqUnVtIIBcENR6YyQ6vtTxG6dWHinqIHzsWFPeDagLhfTXhPsRyz9N
 4A4Zka93CHG6WVpF9W4vBH+Ksrso/VsZegLS9CrOPzbiFwsY9GvQe07KfNcr2juPJbO4y+Txh
 EwVCtTOqgBcRVEbG8HlxpjYLR5RinofesWeCH5t9vNS3uyv1u8FBiHeLZRkjYMpBaIlx00KZP
 1a754+CXrNwzLfSDa6QlDjir7PaFDi8BiFc6GOkvVgWy42DKsLLTiJIs3j5BvgCv4FwyIa+1n
 ILdKoK0kKjqvXossuJ/PRAIH/Xu3fajc/FBSydewXortrNT50zSnnhM6/0qkdV4ZDJArLNnxF
 Uk/dSDk4B0sMft3sDG4ZvHVyWhzxbv0pjZ6RuNYoRvJsNPow75LqvfZyy05NbCEi2ug0SkkWC
 B7VtDDy3A4Fcr0+pcyQ84tXqdKqUAQEZKubWqZl29QKuRnfuUwQ+RuIABeBcnppKstjSe2kwf
 uQ4bGOoA+XB52FA9jNTfg5o0Gfipld3PwzNA1kaMDQzktj09qXTc+crKL2God0QDM6bxxS3Js
 wXxrSr
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 19:07, Yao Zi wrote:
> From: Jiaxun Yang <jiaxun.yang@flygoat.com>
>=20
> start.S for initialisation, smp_secondary routine for
> a spin-table like interface for secondary cpus.
>=20
> Signed-off-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
> Signed-off-by: Yao Zi <me@ziyao.cc>
> Reviewed-by: Simon Glass <sjg@chromium.org>
> ---
>=20
> Changed since v7
> - Explicitly disable paging and setup memory access types on entry
> - Remove setup of direct mapping window
> - Don't invoke enable_caches() from start.S, cache operations aren't
>    really supported with this series
>=20
> No changes since v3
>=20
> Changed from v2
> - Add copyright to cpu/cpu.c
> - Drop unnecessary includes from cpu/cpu.c
> - Drop "resetting..." message from reset_cpu()
> - Fix misleading comment about t1 in start.S
> - Remove "move sp, s0" after board_init_f_alloc_reserve from start.S
> - Clean up whitespaces in start.S
>=20
> Changed from v1
> - Replace t6, which is volatile across C function boundaries, with s5
>    to hold relocation offset in start.S
> - Fix typo "CLear" in smp_secondary.S
> ---
>   arch/loongarch/cpu/Makefile        |   4 +
>   arch/loongarch/cpu/cpu.c           |  17 +++
>   arch/loongarch/cpu/smp_secondary.S |  55 ++++++++++
>   arch/loongarch/cpu/start.S         | 166 +++++++++++++++++++++++++++++
>   4 files changed, 242 insertions(+)
>   create mode 100644 arch/loongarch/cpu/cpu.c
>   create mode 100644 arch/loongarch/cpu/smp_secondary.S
>   create mode 100644 arch/loongarch/cpu/start.S
>=20
> diff --git a/arch/loongarch/cpu/Makefile b/arch/loongarch/cpu/Makefile
> index 3dbed94cc624..d3c38a16d057 100644
> --- a/arch/loongarch/cpu/Makefile
> +++ b/arch/loongarch/cpu/Makefile
> @@ -3,3 +3,7 @@
>   # Copyright (C) 2024 Jiaxun yang <jiaxun.yang@flygoat.com>
>   #
>  =20
> +extra-y =3D start.o
> +
> +obj-y +=3D cpu.o
> +obj-y +=3D smp_secondary.o
> diff --git a/arch/loongarch/cpu/cpu.c b/arch/loongarch/cpu/cpu.c
> new file mode 100644
> index 000000000000..38005d576458
> --- /dev/null
> +++ b/arch/loongarch/cpu/cpu.c
> @@ -0,0 +1,17 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2018, Bin Meng <bmeng.cn@gmail.com>
> + * Copyright (C) 2024 Jiaxun Yang <jiaxun.yang@flygoat.com>
> + * Copyright (C) 2026 Yao Zi <me@ziyao.cc>
> + */
> +
> +#include <hang.h>
> +#include <stdio.h>
> +
> +#if !CONFIG_IS_ENABLED(SYSRESET)
> +void reset_cpu(void)
> +{
> +	printf("reset not supported yet\n");
> +	hang();
> +}
> +#endif
> diff --git a/arch/loongarch/cpu/smp_secondary.S b/arch/loongarch/cpu/smp=
_secondary.S
> new file mode 100644
> index 000000000000..4ef4b16a3fb6
> --- /dev/null
> +++ b/arch/loongarch/cpu/smp_secondary.S
> @@ -0,0 +1,55 @@
> +/* SPDX-License-Identifier: GPL-2.0+ */
> +/*
> + * Loop to run on secondary cores for LoongArch CPU
> + *
> + * Copyright (C) 2024 Jiaxun Yang <jiaxun.yang@flygoat.com>
> + */
> +
> +#include <linux/linkage.h>
> +#include <asm/asm.h>
> +#include <asm/loongarch.h>
> +#include <asm/arch/entry-init.h>
> +
> +ENTRY(secondary_core_loop)
> +	smp_secondary_setup
> +
> +	PTR_LI		t0, LOONGARCH_IOCSR_MBUF0
> +	LONG_IOCSRWR	zero, t0
> +
> +	/* Enable IPI interrupt for wakeup */
> +	LONG_LI		t0, ECFGF_IPI
> +	csrxchg		t0, t0, LOONGARCH_CSR_ECFG
> +
> +	LONG_LI		t0, 0xffffffff
> +	li.w		t1, LOONGARCH_IOCSR_IPI_CLEAR
> +	iocsrwr.w	t0, t1
> +	li.w		t1, LOONGARCH_IOCSR_IPI_EN
> +	iocsrwr.w	t0, t1
> +
> +	/* t1 for spin table */
> +	PTR_LI		t1, LOONGARCH_IOCSR_MBUF0
> +
> +1:
> +	/* Query spin table */
> +	idle 0
> +	nop
> +	iocsrrd.w	t0, t1
> +	beqz		t0, 1b
> +
> +	/* Clear IPI interrupt */
> +	PTR_LI		t1, LOONGARCH_IOCSR_IPI_STATUS
> +	iocsrrd.w	t0, t1
> +	PTR_LI		t1, LOONGARCH_IOCSR_IPI_CLEAR
> +	iocsrwr.w	t0, t1
> +
> +	/* Mask all interrupts */
> +	LONG_LI		t0, ECFG0_IM
> +	csrxchg		zero, t0, LOONGARCH_CSR_ECFG
> +
> +	/* Jump to secondary core */
> +	PTR_LI		t1, LOONGARCH_IOCSR_MBUF0
> +	LONG_IOCSRRD	t0, t1
> +	/* If we ever return, put us back to the loop */
> +	la.pcrel	ra, secondary_core_loop
> +	jirl		zero, t0, 0
> +END(secondary_core_loop)
> diff --git a/arch/loongarch/cpu/start.S b/arch/loongarch/cpu/start.S
> new file mode 100644
> index 000000000000..60db1cad5e0e
> --- /dev/null
> +++ b/arch/loongarch/cpu/start.S
> @@ -0,0 +1,166 @@
> +/* SPDX-License-Identifier: GPL-2.0+ */
> +/*
> + * Startup Code for LoongArch CPU
> + *
> + * Copyright (C) 2024 Jiaxun Yang <jiaxun.yang@flygoat.com>
> + */
> +
> +#include <asm-offsets.h>
> +#include <config.h>
> +#include <elf.h>
> +#include <system-constants.h>
> +#include <asm/addrspace.h>
> +#include <asm/asm.h>
> +#include <asm/loongarch.h>
> +#include <asm/tlb.h>
> +#include <asm/arch/entry-init.h>
> +
> +#define BOOTCORE_ID		0
> +
> +.section .text
> +.globl _start
> +_start:
> +	/* Allow arch specific setup code for MCSR stuff */
> +	entry_setup
> +
> +	/* Disable interrupt, enter direct addressing mode */
> +	LONG_LI		t0, CSR_CRMD_IE | CSR_CRMD_DA | CSR_CRMD_PG	| \
> +			    (MAT_SUC << CSR_CRMD_DACM_SHIFT)		| \
> +			    (MAT_CC << CSR_CRMD_DACF_SHIFT)
> +	LONG_LI		t1, CSR_CRMD_DA				| \
> +			    (MAT_SUC << CSR_CRMD_DACM_SHIFT)	| \
> +			    (MAT_CC << CSR_CRMD_DACF_SHIFT)
> +	csrxchg		t1, t0, LOONGARCH_CSR_CRMD
> +
> +	/* Configure reset ebase */
> +	la.pcrel	t0, exception_entry
> +	csrwr		t0, LOONGARCH_CSR_EENTRY
> +
> +	/* Branch out for nonboot core */
> +	csrrd		t0, LOONGARCH_CSR_CPUID
> +	andi		t0, t0, CSR_CPUID_COREID
> +	LONG_LI		t1, BOOTCORE_ID
> +	bne		t1, t0, secondary_core_loop
> +
> +/*
> + * Set stackpointer in internal/ex RAM to call board_init_f
> + */
> +call_board_init_f:
> +	PTR_LI		t0, (SYS_INIT_SP_ADDR & STACK_ALIGN)
> +	move		sp, t0			/* save stack pointer */
> +/*
> + * Now sp points to the right stack belonging to current CPU.
> + * It's essential before any function call, otherwise, we get data-race=
.
> + */
> +
> +call_board_init_f_0:
> +	/* find top of reserve space */
> +	PTR_LI		t1, 1
> +	PTR_SLL		t1, t1, CONFIG_STACK_SIZE_SHIFT
> +	PTR_SUB		a0, t0, t1		/* t1 -> size of one CPU stack */
> +	bl		board_init_f_alloc_reserve
> +
> +	/* Set global pointer to u0 ($r21) */
> +	move		u0, a0
> +	bl		board_init_f_init_reserve
> +
> +	bl		probe_caches
> +
> +#ifdef CONFIG_DEBUG_UART
> +	bl		debug_uart_init
> +#endif
> +
> +	move		a0, zero		/* a0 <-- boot_flags =3D 0 */
> +	la.pcrel	t5, board_init_f
> +	jirl		ra, t5, 0		/* jump to board_init_f() */
> +
> +/*
> + * void relocate_code(addr_sp, gd, addr_moni)
> + *
> + * This "function" does not return, instead it continues in RAM
> + * after relocating the monitor code.
> + *
> + */
> +.globl relocate_code
> +relocate_code:
> +	move		s2, a0			/* save addr_sp */
> +	move		s3, a1			/* save addr of gd */
> +	move		s4, a2			/* save addr of destination */
> +
> +/*
> + *Set up the stack
> + */
> +stack_setup:
> +	move		sp, s2
> +	la.pcrel	t0, _start
> +	PTR_SUB		s5, s4, t0		/* s5 <- relocation offset */
> +	beq		t0, s4, clear_bss	/* skip relocation */
> +
> +	move		t1, s4			/* t1 <- scratch for copy_loop */
> +	la.pcrel	t2, __bss_start		/* t2 <- source end address */
> +
> +copy_loop:
> +	LONG_L		t5, t0, 0
> +	PTR_ADDI	t0, t0, LONGSIZE
> +	LONG_S		t5, t1, 0
> +	PTR_ADDI	t1, t1, LONGSIZE
> +	blt		t0, t2, copy_loop
> +
> +/*
> + * Update dynamic relocations after board_init_f
> + */
> +fix_rela_dyn:
> +	la.pcrel	t1, __rel_dyn_start
> +	la.pcrel	t2, __rel_dyn_end
> +	beq		t1, t2, clear_bss
> +	PTR_ADD		t1, t1, s5		/* t1 <- rela_dyn_start in RAM */
> +	PTR_ADD		t2, t2, s5		/* t2 <- rela_dyn_end in RAM */
> +
> +6:
> +	PTR_L		t5, t1, PTRSIZE		/* t5 <-- relocation info:type */
> +	PTR_LI		t3, R_LARCH_RELATIVE	/* reloc type R_LARCH_RELATIVE */
> +	bne		t5, t3, 8f		/* skip non-RELATIVE entries */
> +	PTR_L		t3, t1, 0
> +	PTR_L		t5, t1, (PTRSIZE * 2)	/* t5 <-- addend */
> +	PTR_ADD		t5, t5, s5		/* t5 <-- location to fix up in RAM */
> +	PTR_ADD		t3, t3, s5		/* t3 <-- location to fix up in RAM */
> +	PTR_S		t5, t3, 0
> +8:
> +	PTR_ADDI	t1, t1, (PTRSIZE * 3)
> +	blt		t1, t2, 6b
> +
> +
> +	/* Update exception entry */
> +	la.pcrel	t0, exception_entry
> +	PTR_ADD		t0, t0, s5
> +	csrwr		t0, LOONGARCH_CSR_EENTRY
> +
> +clear_bss:
> +	la.pcrel	t0, __bss_start		/* t0 <- rel __bss_start in FLASH */
> +	PTR_ADD		t0, t0, s5		/* t0 <- rel __bss_start in RAM */
> +	la.pcrel	t1, __bss_end		/* t1 <- rel __bss_end in FLASH */
> +	PTR_ADD		t1, t1, s5		/* t1 <- rel __bss_end in RAM */
> +
> +clbss_l:
> +	LONG_S		zero, t0, 0		/* clear loop... */
> +	PTR_ADDI	t0, t0, LONGSIZE
> +	blt		t0, t1, clbss_l
> +
> +
> +/*
> + * We are done. Do not return, instead branch to second part of board
> + * initialization, now running from RAM.
> + */
> +call_board_init_r:
> +	bl		invalidate_icache_all
> +	bl		flush_dcache_all
> +	la.pcrel	t0, board_init_r        /* offset of board_init_r() */
> +	PTR_ADD		t4, t0, s5		/* real address of board_init_r() */
> +/*
> + * setup parameters for board_init_r
> + */
> +	move		a0, s3			/* gd_t */
> +	move		a1, s4			/* dest_addr */
> +	move		s0, zero		/* fp =3D=3D NULL */
> +	jirl		ra, t4, 0		/* jump to board_init_r() */
> +

Nits.

Applying: LoongArch: CPU assembly routines
.git/rebase-apply/patch:278: new blank line at EOF.
+
warning: 1 line adds whitespace errors.

Please, avoid empty lines at the end of files.

Best regards

Heinrich
